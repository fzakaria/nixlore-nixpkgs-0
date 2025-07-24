From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rocmPackages: 6.3.3 -> 6.4.3
Date: Thu, 24 Jul 2025 03:12:55 +0000
Message-ID: <427944.rc2227228278@nixpkgs.nixlore.dev>
In-Reply-To: <427944.patch.a9df0e86f645@nixpkgs.nixlore.dev>
References: <427944@nixpkgs.nixlore.dev> <427944.patch.a9df0e86f645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427944#discussion_r2227228278
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/6/aqlprofile/default.nix b/pkgs/development/rocm-modules/6/aqlprofile/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "aqlprofile";
> +  version = "unstable";
> +
> +  src = fetchFromGitHub {
> +    owner = "ROCm";
> +    repo = "aqlprofile";
> +    # TODO: AMD haven't tagged anything in this repo, once that's fixed we can point

Asking upstream to tag releases https://github.com/ROCm/aqlprofile/issues/14
