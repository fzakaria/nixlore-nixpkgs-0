From: "leana8959" <leana8959@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/wpa_supplicant: allow duplicate network blocks
Date: Sun, 14 Sep 2025 09:51:24 +0000
Message-ID: <441410.rc2347227108@nixpkgs.nixlore.dev>
In-Reply-To: <441410.rc2346794367@nixpkgs.nixlore.dev>
References: <441410@nixpkgs.nixlore.dev> <441410.rc2346794367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441410#discussion_r2347227108
X-GitHub-Login: leana8959
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/wpa_supplicant.nix b/nixos/tests/wpa_supplicant.nix
> @@ -12,9 +12,33 @@ let
>    };
> 
>    naughtyPassphrase = ''!,./;'[]\-=<>?:"{}|_+@$%^&*()`~ # ceci n'est pas un commentaire'';
> +  naughtyPassphrase' = "correct-horse-battery-staple";

You're right, I only kept the second test and removed the rest.
