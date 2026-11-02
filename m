From: "charludo" <charludo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] home-assistant-custom-components.uix: init
Date: Mon, 02 Nov 2026 13:33:45 +0000
Message-ID: <577766.rc4442992374@nixpkgs.nixlore.dev>
In-Reply-To: <577766.rc4442791247@nixpkgs.nixlore.dev>
References: <577766@nixpkgs.nixlore.dev> <577766.rc4442791247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577766#discussion_r4442992374
X-GitHub-Login: charludo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-components/uix/package.nix b/pkgs/servers/home-assistant/custom-components/uix/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +  buildPhase = ''
> +    runHook preBuild
> +
> +    npm run build
> +
> +    runHook postBuild
> +  '';
> +

Done, though a couple needed to be disabled.
