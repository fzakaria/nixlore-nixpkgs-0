From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ramalama: 0.15.0 -> 0.17.1
Date: Mon, 16 Feb 2026 11:11:44 +0000
Message-ID: <482154.rc2811886717@nixpkgs.nixlore.dev>
In-Reply-To: <482154.patch.d7430edb3d04@nixpkgs.nixlore.dev>
References: <482154@nixpkgs.nixlore.dev> <482154.patch.d7430edb3d04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482154#discussion_r2811886717
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/ramalama/package.nix b/pkgs/by-name/ra/ramalama/package.nix
> @@ -7,21 +7,22 @@
>    llama-cpp-vulkan,
>    podman,
>    withPodman ? true,
> +  writableTmpDirAsHomeHook,

TIL :)
