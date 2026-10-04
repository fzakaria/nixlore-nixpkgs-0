From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vortex: init at 2.4.0
Date: Sun, 04 Oct 2026 18:01:45 +0000
Message-ID: <491344.rc4178714875@nixpkgs.nixlore.dev>
In-Reply-To: <491344.rc3523278639@nixpkgs.nixlore.dev>
References: <491344@nixpkgs.nixlore.dev> <491344.rc3523278639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491344#discussion_r4178714875
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vo/vortex/package.nix b/pkgs/by-name/vo/vortex/package.nix
> @@ -0,0 +1,138 @@
> [...]
> +  pname = "vortex";
> +  version = "2.2.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "Nexus-Mods";
> +    repo = "Vortex";
> +    rev = "v${finalAttrs.version}";
> +    hash = "sha256-1g68wgbqb9ymlispwph9r9zk86jgq81i3zm7j5y848dh73zz0705";

Replaced the invalid source hash with a valid SRI hash for [Vortex 2.4.0](https://github.com/NixOS/nixpkgs/blob/4d03b97ebc62118f88d90c5f2442ea9d79a5eb94/pkgs/by-name/vo/vortex/package.nix#L89-L95). The pinned source and package build successfully on hosted CI.

AI-assisted: OpenCode (Sol-6.1).
