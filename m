From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-custom-components.bambu_lab: init at 2.2.26
Date: Mon, 19 Oct 2026 11:53:07 +0000
Message-ID: <575956.rc4313481167@nixpkgs.nixlore.dev>
In-Reply-To: <575956.patch.d0f041f89f68@nixpkgs.nixlore.dev>
References: <575956@nixpkgs.nixlore.dev> <575956.patch.d0f041f89f68@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575956#discussion_r4313481167
X-GitHub-Login: SuperSandro2000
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

Please only add dependencies here from manifest.json and test dependencies to nativeCheckInputs
