From: "i-love-lean" <i-love-lean@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pipewire-module-xrdp: init at 0.2
Date: Tue, 20 Oct 2026 19:49:16 +0000
Message-ID: <566658.rc4329559137@nixpkgs.nixlore.dev>
In-Reply-To: <566658.rc4322249731@nixpkgs.nixlore.dev>
References: <566658@nixpkgs.nixlore.dev> <566658.rc4322249731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566658#discussion_r4329559137
X-GitHub-Login: i-love-lean
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pipewire-module-xrdp/package.nix b/pkgs/by-name/pi/pipewire-module-xrdp/package.nix

Looks like https://github.com/neutrinolabs/pipewire-module-xrdp/blob/devel/instfiles/load_pw_modules.sh#L74 uses `pactl` to set the default source and sink. But the package seems to work fine without that so I'll just remove the useless `--replace-fail pactl`.
