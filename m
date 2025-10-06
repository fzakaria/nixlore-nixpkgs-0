From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ruffle: drop openh264 override; add x11 argument; fix version
Date: Mon, 06 Oct 2025 03:12:29 +0000
Message-ID: <448931.rc2404849637@nixpkgs.nixlore.dev>
In-Reply-To: <448931.rc2404775404@nixpkgs.nixlore.dev>
References: <448931@nixpkgs.nixlore.dev> <448931.rc2404775404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448931#discussion_r2404849637
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/ruffle/package.nix b/pkgs/by-name/ru/ruffle/package.nix
> @@ -18,25 +21,41 @@
>    curl,
>    jq,
>    nix-update,
> +  withX11 ? true,

Okay I've made it a little more clear that `runtimeDependencies` is an optional attribute for Linux by adding parens around the list concatenation.
