From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-custom-components.adaptive_lighting: 1.32.0 -> 1.34.1
Date: Thu, 10 Dec 2026 22:49:20 +0000
Message-ID: <600522.rc4880448709@nixpkgs.nixlore.dev>
In-Reply-To: <600522.patch.6c152410c236@nixpkgs.nixlore.dev>
References: <600522@nixpkgs.nixlore.dev> <600522.patch.6c152410c236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600522#discussion_r4880448709
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-components/adaptive_lighting/package.nix b/pkgs/servers/home-assistant/custom-components/adaptive_lighting/package.nix
> @@ -8,13 +8,13 @@
> [...]
>      owner = "basnijholt";
>      repo = "adaptive-lighting";
>      tag = "v${version}";
> -    hash = "sha256-+MO9wl4nu/yJ7Lyt1kf/thGcjNjR17cPkFAYZqfVzQ8=";
> +    hash = "sha256-nQI6LDPK8BWzm+3Id6SPdfWhIniSgSTZBj2oHGgpVq0=";
>    };
>  
>    dependencies = [

ulid-transform is no longer required.
