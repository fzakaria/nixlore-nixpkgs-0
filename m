From: "aaronjheng" <aaronjheng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] containerlab: 0.68.0 -> 0.69.1
Date: Thu, 24 Jul 2025 08:41:11 +0000
Message-ID: <427992.rc2227856263@nixpkgs.nixlore.dev>
In-Reply-To: <427992.patch.91ce4ce6b250@nixpkgs.nixlore.dev>
References: <427992@nixpkgs.nixlore.dev> <427992.patch.91ce4ce6b250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427992#discussion_r2227856263
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/containerlab/package.nix b/pkgs/by-name/co/containerlab/package.nix
> @@ -8,16 +8,16 @@
> [...]
> +  version = "0.69.1";
>  
>    src = fetchFromGitHub {
>      owner = "srl-labs";
>      repo = "containerlab";
> -    tag = "v${finalAttrs.version}";
> -    hash = "sha256-x6QDwduAMCD+Trj0awQXW0Tdleb2U6YBi/7mdMB6V/8=";
> +    rev = "v${finalAttrs.version}";

Please revert this. Per nixpkgs manual:

> rev corresponds to the Git commit hash or tag (e.g v1.0) that will be downloaded from Git. If you need to fetch a tag however, you should prefer to use the tag parameter which achieves this in a safer way with less boilerplate.
