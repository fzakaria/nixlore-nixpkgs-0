From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rumqttd: init at 0.20.0
Date: Fri, 26 Sep 2025 22:32:42 +0000
Message-ID: <440742.rc2383609575@nixpkgs.nixlore.dev>
In-Reply-To: <440742.patch.5579d4487dcc@nixpkgs.nixlore.dev>
References: <440742@nixpkgs.nixlore.dev> <440742.patch.5579d4487dcc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440742#discussion_r2383609575
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/rumqttd/package.nix b/pkgs/by-name/ru/rumqttd/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +  meta = {
> +    description = "High performance MQTT broker";
> +    homepage = "https://rumqtt.bytebeam.io/";
> +    changelog = "https://github.com/bytebeamio/rumqtt/releases/tag/rumqttd-${finalAttrs.version}";
> +    mainProgram = "rumqttd";
> +    license = lib.licenses.asl20;
> +    platforms = lib.platforms.linux;

It's fine on darwin as well.
