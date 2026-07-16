From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/77] treewide: drop `x86_64-darwin` from update scripts
Date: Thu, 16 Jul 2026 22:07:16 +0000
Message-ID: <541166.rc3599248819@nixpkgs.nixlore.dev>
In-Reply-To: <541166.patch.ec11a3817c69@nixpkgs.nixlore.dev>
References: <541166@nixpkgs.nixlore.dev> <541166.patch.ec11a3817c69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541166#discussion_r3599248819
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/chromium/info.json b/pkgs/applications/networking/browsers/chromium/info.json
> @@ -3,7 +3,6 @@
>      "version": "150.0.7871.124",
>      "chromedriver": {
>        "version": "150.0.7871.125",
> -      "hash_darwin": "sha256-HJTBS6eRmAsxrn7WW4hCxMCXdzn+1PYz1W0uZHJ38yk=",

I would have preferred if the hash for `x86_64-darwin` had stayed in this lockfile for the remaining support window of `26.05` even if unused. ec11a3817c69b96f9f7bcfda8545c7117f54e5a2 just made backports to `26.05` for `chromium` bumps (which `chromedriver` is part of) unreasonably painful.

Was that intended?
