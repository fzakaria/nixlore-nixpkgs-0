From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_h2o:_2.3.0.20250717_=E2=86=92_2.3.0-untagged-20?= =?utf-8?q?25-08-14?=
Date: Sat, 16 Aug 2025 08:48:13 +0000
Message-ID: <433400.rc2280321894@nixpkgs.nixlore.dev>
In-Reply-To: <433400.rc2279533529@nixpkgs.nixlore.dev>
References: <433400@nixpkgs.nixlore.dev> <433400.rc2279533529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433400#discussion_r2280321894
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/h2/h2o/package.nix b/pkgs/by-name/h2/h2o/package.nix
> @@ -23,13 +23,13 @@
>  
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "h2o";
> -  version = "2.3.0.20250717";
> +  version = "2.3.0.20250814";

I see your point, but the naming convention for these kinds of updates is `...-unstable-...` in Nixpkgs. That's also used by the auto-update bots. So as long as you're referencing a commit hash with `rev` and only changing the date in the version number - this is "unstable".

Maybe you can add a comment above the version number explaining that this is considered "stable" by upstream.
