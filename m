From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-custom-components.openwb2mqtt: init at 0.3.1
Date: Sun, 19 Oct 2025 04:47:45 +0000
Message-ID: <453425.rc2442759077@nixpkgs.nixlore.dev>
In-Reply-To: <453425.patch.e44066931783@nixpkgs.nixlore.dev>
References: <453425@nixpkgs.nixlore.dev> <453425.patch.e44066931783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453425#discussion_r2442759077
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-components/openwb2mqtt/package.nix b/pkgs/servers/home-assistant/custom-components/openwb2mqtt/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +    export PYTHONPATH="${homeassistant.src}:$PYTHONPATH"
> +  '';
> +
> +  meta = {
> +    changelog = "https://github.com/a529987659852/openwb2mqtt/releases/tag/${src.tag}";
> +    description = "Home Assistant Integration for openWB (Version 2)";
> +    homepage = "https://github.com/a529987659852/openwb2mqtt";
> +    license = lib.licenses.unfree;

Upstream doesn't seem to want to add a license: https://github.com/a529987659852/openwb2mqtt/issues/15
