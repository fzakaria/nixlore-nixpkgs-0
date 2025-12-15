From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graphite: init at 0-unstable-2025-01-06
Date: Mon, 15 Dec 2025 13:49:13 +0000
Message-ID: <428206.rc2619519158@nixpkgs.nixlore.dev>
In-Reply-To: <428206.r3578238397@nixpkgs.nixlore.dev>
References: <428206@nixpkgs.nixlore.dev> <428206.r3578238397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428206#discussion_r2619519158
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/graphite-editor/package.nix b/pkgs/by-name/gr/graphite-editor/package.nix

I feel like this should just be a `symlinkJoin` plus a `writeFile` with the contents of the JSON file within it
