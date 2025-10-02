From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-custom-components.hass-scene_presets: init at 2.3.1
Date: Thu, 02 Oct 2025 12:23:45 +0000
Message-ID: <446956.rc2398622604@nixpkgs.nixlore.dev>
In-Reply-To: <446956@nixpkgs.nixlore.dev>
References: <446956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446956#discussion_r2398622604
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-components/hass-scene_presets/disable-custom-presets.diff b/pkgs/servers/home-assistant/custom-components/hass-scene_presets/disable-custom-presets.diff
> @@ -0,0 +1,13 @@
> [...]
> +--- a/custom_components/scene_presets/file_utils.py
> ++++ b/custom_components/scene_presets/file_utils.py
> +@@ -12,7 +12,7 @@ VERSION = MANIFEST['version']
> + 
> + 
> + 
> +-os.makedirs(os.path.join(BASE_PATH, 'userdata/custom/assets'), exist_ok=True)
> ++# os.makedirs(os.path.join(BASE_PATH, 'userdata/custom/assets'), exist_ok=True)

Can we rather change where those custom presets and assets are stored?
It would be worth opening an upstream issue.
