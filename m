From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] voiceio: init at 1.18.2
Date: Thu, 12 Nov 2026 22:15:17 +0000
Message-ID: <586055.rc4557041431@nixpkgs.nixlore.dev>
In-Reply-To: <586055.patch.c199a00ff92b@nixpkgs.nixlore.dev>
References: <586055@nixpkgs.nixlore.dev> <586055.patch.c199a00ff92b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586055#discussion_r4557041431
X-GitHub-Login: Pandapip1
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

Again, haven't ever seen this pattern used elsewhere, and its naming seems a bit confusing. Consider using `python3.pkgs` in place of `py` elsewhere.
