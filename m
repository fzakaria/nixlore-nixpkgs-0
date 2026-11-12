From: "trvorth" <trvorth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] voiceio: init at 1.18.2
Date: Thu, 12 Nov 2026 23:09:50 +0000
Message-ID: <586055.rc4557519374@nixpkgs.nixlore.dev>
In-Reply-To: <586055.rc4557041431@nixpkgs.nixlore.dev>
References: <586055@nixpkgs.nixlore.dev> <586055.rc4557041431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586055#discussion_r4557519374
X-GitHub-Login: trvorth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vo/voiceio/package.nix b/pkgs/by-name/vo/voiceio/package.nix
> @@ -0,0 +1,132 @@
> [...]
> +  wtype,
> +  xclip,
> +  xdotool,
> +  ydotool,
> +}:
> +
> +let
> +  py = python3.pkgs;

Done in c7d03e20 — the `py` alias is gone; `python3.pkgs` is used directly.
