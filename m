From: "srieger1" <srieger1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] containerlab: 0.68.0 -> 0.69.1
Date: Thu, 24 Jul 2025 08:56:28 +0000
Message-ID: <427992.rc2227894746@nixpkgs.nixlore.dev>
In-Reply-To: <427992.rc2227856263@nixpkgs.nixlore.dev>
References: <427992@nixpkgs.nixlore.dev> <427992.rc2227856263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427992#discussion_r2227894746
X-GitHub-Login: srieger1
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

Thanks! You're right! Reverted
