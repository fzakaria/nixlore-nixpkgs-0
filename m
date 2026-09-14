From: "c31io" <c31io@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] todesk: 4.7.2.0 -> 4.9.8.1
Date: Mon, 14 Sep 2026 08:25:58 +0000
Message-ID: <563106.rc4003402102@nixpkgs.nixlore.dev>
In-Reply-To: <563106.patch.0ba9ad01f1ad@nixpkgs.nixlore.dev>
References: <563106@nixpkgs.nixlore.dev> <563106.patch.0ba9ad01f1ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563106#discussion_r4003402102
X-GitHub-Login: c31io
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/todesk.nix b/nixos/modules/services/monitoring/todesk.nix
> @@ -36,6 +49,7 @@ in
>          PrivateTmp = true;
>          StateDirectory = "todesk";
>          StateDirectoryMode = "0777"; # Desktop application read and write /opt/todesk/config/config.ini. Such a pain!
> +        LogsDirectory = "todesk"; # The daemon writes its own logs to /var/log/todesk, which ProtectSystem would otherwise deny.

The log directory, verified
