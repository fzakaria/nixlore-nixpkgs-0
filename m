From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zen-browser: init at 1.23.4b
Date: Sat, 24 Oct 2026 16:01:20 +0000
Message-ID: <578360.c6386365351@nixpkgs.nixlore.dev>
In-Reply-To: <578360@nixpkgs.nixlore.dev>
References: <578360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578360#issuecomment-6386365351
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Considering this is a browser, this falls under this policy:

> Any security-critical fast-moving package such as Chrome or Firefox (or their forks) must have at least one committer among the maintainers, who actively reviews, merges and backports updates. This ensures no critical fixes are delayed unnecessarily, endangering unsuspecting users.

per [README.md#quick-start-to-adding-a-package](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#quick-start-to-adding-a-package)

Already blocked due to this reason [here](https://github.com/NixOS/nixpkgs/pull/530731), so it will need a committer interested in maintaining it to move forward.
