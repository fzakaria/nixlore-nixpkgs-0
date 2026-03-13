From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.telethon, mautrix-telethon: fix build
Date: Fri, 13 Mar 2026 19:18:16 +0000
Message-ID: <499456.rc2933304705@nixpkgs.nixlore.dev>
In-Reply-To: <499456.patch.5015a4faf957@nixpkgs.nixlore.dev>
References: <499456@nixpkgs.nixlore.dev> <499456.patch.5015a4faf957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499456#discussion_r2933304705
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/telethon/default.nix b/pkgs/development/python-modules/telethon/default.nix
> @@ -24,21 +24,8 @@ buildPythonPackage rec {
> [...]
> -  ++ lib.optionals (lib.versionOlder version "1.40.1") [
> -    (fetchpatch {
> -      url = "https://github.com/LonamiWebs/Telethon/commit/ae9c798e2c3648ff40dee1b3f371f5d66851642e.patch";
> -      name = "fix_test_messages_test.patch";
> -      hash = "sha256-8SJm8EE6w7zRQxt1NuTX6KP1MTYPiYO/maJ5tOA2I9w=";
> -    })
> -  ];
> +  # Note: Upstream repo has been archived so this is EOL

Actually, it looks like they just [moved to Codeberg](https://codeberg.org/Lonami/Telethon). But no fix for this yet AFAICT.

LGTM otherwise.
