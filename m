From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deno: add dx alias
Date: Wed, 28 Jan 2026 21:09:30 +0000
Message-ID: <484647.rc2738619774@nixpkgs.nixlore.dev>
In-Reply-To: <484647.patch.e36030058dc5@nixpkgs.nixlore.dev>
References: <484647@nixpkgs.nixlore.dev> <484647.patch.e36030058dc5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484647#discussion_r2738619774
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/deno/package.nix b/pkgs/by-name/de/deno/package.nix
> @@ -8,6 +8,7 @@
>    yq,
>    protobuf,
>    installShellFiles,
> +  makeWrapper,

Please check if you can use `makeBinaryWrapper` (it should be the default).
