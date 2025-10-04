From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dingtalk: init linux at 8.1.0.6021101 and darwin at 8.2.10
Date: Sat, 04 Oct 2025 12:54:52 +0000
Message-ID: <431371.rc2403958751@nixpkgs.nixlore.dev>
In-Reply-To: <431371.patch.1d7eb31f9c3f@nixpkgs.nixlore.dev>
References: <431371@nixpkgs.nixlore.dev> <431371.patch.1d7eb31f9c3f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431371#discussion_r2403958751
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/dingtalk/sources.nix b/pkgs/by-name/di/dingtalk/sources.nix
> @@ -0,0 +1,33 @@
> [...]
> +      hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
> +    };
> +  };
> +  x86_64-darwin = {
> +    version = "8.0.11-49716301";
> +    src = fetchurl {
> +      url = "https://dtapp-pub.dingtalk.com/dingtalk-desktop/mac_dmg/Release/DingTalk_v8.0.11-49716301_universal.dmg";
> +      hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";

```suggestion
      url = "https://dtapp-pub.dingtalk.com/dingtalk-desktop/mac_dmg/Release/DingTalk_v8.0.11-Installer_49716301_universal.dmg";
      hash = "sha256-0H0bLhw+st7cUVbNYFUswBk+lxt8NJy1AwDNZtkCSrg=";
```
