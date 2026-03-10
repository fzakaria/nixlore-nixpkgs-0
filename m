From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] holo-daemon: 0.8.0 -> 0.9.0; init modular service
Date: Tue, 10 Mar 2026 14:23:37 +0000
Message-ID: <498536.rc2912119107@nixpkgs.nixlore.dev>
In-Reply-To: <498536.patch.1a35a413ac3a@nixpkgs.nixlore.dev>
References: <498536@nixpkgs.nixlore.dev> <498536.patch.1a35a413ac3a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498536#discussion_r2912119107
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ho/holo-daemon/service.nix b/pkgs/by-name/ho/holo-daemon/service.nix
> @@ -0,0 +1,138 @@
> [...]
> +  };
> +
> +  config = {
> +    holo-daemon = {
> +      settings = {
> +        user = "holo";
> +      };
> +    };

Shouldn't be necessary as a option default is already set.
