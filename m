From: "provokateurin" <provokateurin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] chipass: init at 2026.09.0
Date: Sun, 20 Sep 2026 10:18:58 +0000
Message-ID: <565190.rc4056711941@nixpkgs.nixlore.dev>
In-Reply-To: <565190.rc4056706507@nixpkgs.nixlore.dev>
References: <565190@nixpkgs.nixlore.dev> <565190.rc4056706507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565190#discussion_r4056711941
X-GitHub-Login: provokateurin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chipass/chromium-native-messaging-host.json b/pkgs/by-name/ch/chipass/chromium-native-messaging-host.json
> @@ -0,0 +1,11 @@
> [...]
> +    "name": "org.keepassxc.keepassxc_browser",
> +    "description": "ChiPass integration with native messaging support",
> +    "path": "@out@/bin/ChiPass-proxy",
> +    "type": "stdio",
> +    "allowed_origins": [
> +        "chrome-extension://iopaggbpplllidnfmcghoonnokmjoicf/",
> +        "chrome-extension://oboonakemofpalcgghocfoadofidjkkk/",
> +        "chrome-extension://pdffhmdngciaglkoonimfcmckehcpafo/"

I just copied it from the KeepassXC files, so I don't know :woman_shrugging:
