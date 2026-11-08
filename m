From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] winbox4: 4.4 -> 4.5
Date: Sun, 08 Nov 2026 22:58:34 +0000
Message-ID: <585135.r5820067864@nixpkgs.nixlore.dev>
In-Reply-To: <585135@nixpkgs.nixlore.dev>
References: <585135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585135#pullrequestreview-5820067864
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

As a reviewer i generally appreciate a Changelog. So here it is:

What's new in 4.5 (2026-11-03):

- ui: rewrite combobox to support filtering/suggestions;
- app: ignore QML_DISABLE_DISK_CACHE env variable in case user has set it somehow;
- routeros-api: add support for new ui types;
- table: compact enable/disable/remove/comment buttons when there is no space;
- table: optimize fields where data are retrieved from other table (e.g. DHCP Leases -> Bridge Port);
- table: optimize large ordered list rendering (e.g. Log);
- table: show tools in toolbar as buttons if there is space available;
- ui: add topology support;
- ui: change text selection color in dark mode;
- ui: make input field and table cell text color brighter in dark mode;
- ui: rework bar graphs ui;
- ui: update and add new icons;
- ui: update icons for users tables;

Source: https://download.mikrotik.com/routeros/winbox/4.5/CHANGELOG

Reviewed-by: herbetom <herbetom@users.noreply.github.com>
