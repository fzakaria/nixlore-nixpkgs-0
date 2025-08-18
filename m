From: "rake5k" <rake5k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hid-fanatecff: Init at 0.2.2
Date: Mon, 18 Aug 2025 11:18:37 +0000
Message-ID: <434560.rc2282108754@nixpkgs.nixlore.dev>
In-Reply-To: <434560.rc2281131016@nixpkgs.nixlore.dev>
References: <434560@nixpkgs.nixlore.dev> <434560.rc2281131016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434560#discussion_r2282108754
X-GitHub-Login: rake5k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/hid-fanatecff/default.nix b/pkgs/os-specific/linux/hid-fanatecff/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "hid-fanatecff";
> +  version = "0.2.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "gotzl";
> +    repo = "hid-fanatecff";
> +    rev = finalAttrs.version;

Please believe me, I tried it before but didn't work. Then I recognized that I branched off from an ancient state of `master` ...
