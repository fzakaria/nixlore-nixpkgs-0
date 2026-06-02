From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] home-assistant-custom-components.goodwe: init at 0.9.9.30
Date: Tue, 02 Jun 2026 16:44:35 +0000
Message-ID: <526973.rc3342900705@nixpkgs.nixlore.dev>
In-Reply-To: <526973.patch.434dee03acb0@nixpkgs.nixlore.dev>
References: <526973@nixpkgs.nixlore.dev> <526973.patch.434dee03acb0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526973#discussion_r3342900705
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-components/goodwe/package.nix b/pkgs/servers/home-assistant/custom-components/goodwe/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +  ignoreVersionRequirement = [ "goodwe" ];
> +
> +  meta = {
> +    changelog = "https://github.com/mletenay/home-assistant-goodwe-inverter/releases/tag/${src.tag}";
> +    description = "Experimental version of Home Assistant integration for Goodwe solar inverters";
> +    homepage = "https://github.com/mletenay/home-assistant-goodwe-inverter";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ netpleb ];

You need to add yourself to `maintainers/maintainer-list.nix` in a separate commit called `maintainers: add netpleb`.
