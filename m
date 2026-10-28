From: "knightfemale" <knightfemale@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rustdesk: drop, rustdesk-flutter: rename to rustdesk, libsciter: drop
Date: Wed, 28 Oct 2026 03:29:09 +0000
Message-ID: <579827.rc4396603668@nixpkgs.nixlore.dev>
In-Reply-To: <579827.rc4395762988@nixpkgs.nixlore.dev>
References: <579827@nixpkgs.nixlore.dev> <579827.rc4395762988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579827#discussion_r4396603668
X-GitHub-Login: knightfemale
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/rustdesk/package.nix b/pkgs/by-name/ru/rustdesk/package.nix
> @@ -1,158 +1,274 @@
> [...]
> +    tag = version;
>      fetchSubmodules = true;
>      hash = "sha256-1xa7X+swBIb8Lz3c6m8SeNZAiJWNCUpw+UbdSsMkeSk=";
>    };
>  
> -  cargoHash = "sha256-Ym4USlB1NJO0bm0cr2l/yZhoUBfxtd2uTkkjrR7iD3o=";
> +  strictDeps = true;
> +  __structuredAttrs = true;

You're right — I verified locally that the build output is identical to the previous one.
