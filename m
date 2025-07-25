From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] eduvpn-daemon: init at 3.3.1
Date: Fri, 25 Jul 2025 00:48:47 +0000
Message-ID: <428103.rc2229863644@nixpkgs.nixlore.dev>
In-Reply-To: <428103.patch.55edeef84715@nixpkgs.nixlore.dev>
References: <428103@nixpkgs.nixlore.dev> <428103.patch.55edeef84715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428103#discussion_r2229863644
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ed/eduvpn-daemon/package.nix b/pkgs/by-name/ed/eduvpn-daemon/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  ldflags = [
> +    "-s"
> +    "-w"
> +  ];
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {

It should better if it is with changelog and platform
