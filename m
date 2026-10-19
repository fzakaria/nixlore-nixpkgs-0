From: "charludo" <charludo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-custom-components.bambu_lab: init at 2.2.26
Date: Mon, 19 Oct 2026 12:26:56 +0000
Message-ID: <575956.rc4313786996@nixpkgs.nixlore.dev>
In-Reply-To: <575956.rc4313481167@nixpkgs.nixlore.dev>
References: <575956@nixpkgs.nixlore.dev> <575956.rc4313481167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575956#discussion_r4313786996
X-GitHub-Login: charludo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-components/bambu_lab/package.nix b/pkgs/servers/home-assistant/custom-components/bambu_lab/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +  dependencies = [
> +    aiofiles
> +    beautifulsoup4
> +    packaging
> +    paho-mqtt
> +    pillow
> +    python-dateutil
> +    requests

Sorry, fixed. Added a `longDescription` telling to add the `mqtt`component as well, since `paho-mqtt` is no longer in the deps.
