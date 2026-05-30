From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_nixfmt:_1.2.0_=E2=86=92_1.3.1?=
Date: Sat, 30 May 2026 23:29:39 +0000
Message-ID: <526158.rc3329459499@nixpkgs.nixlore.dev>
In-Reply-To: <526158.patch.2dcf354cc02b@nixpkgs.nixlore.dev>
References: <526158@nixpkgs.nixlore.dev> <526158.patch.2dcf354cc02b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526158#discussion_r3329459499
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixfmt/generated-package.nix b/pkgs/by-name/ni/nixfmt/generated-package.nix
> @@ -58,6 +58,6 @@ mkDerivation {
>    jailbreak = true;
>    homepage = "https://github.com/NixOS/nixfmt";
>    description = "Official formatter for Nix code";
> -  license = lib.licenses.mpl20;
> +  license = lib.meta.getLicenseFromSpdxId "MPL-2.0";

For my own education, what is this change about?
