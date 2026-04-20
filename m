From: "sotormd" <sotormd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kloak: init at 0.7.8-1
Date: Mon, 20 Apr 2026 13:20:37 +0000
Message-ID: <507060.rc3110927187@nixpkgs.nixlore.dev>
In-Reply-To: <507060.rc3110754435@nixpkgs.nixlore.dev>
References: <507060@nixpkgs.nixlore.dev> <507060.rc3110754435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507060#discussion_r3110927187
X-GitHub-Login: sotormd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kl/kloak/package.nix b/pkgs/by-name/kl/kloak/package.nix

Agreed, the manpage from upstream recommends
```console
$ sudo XDG_RUNTIME_DIR="$XDG_RUNTIME_DIR" WAYLAND_DISPLAY="$WAYLAND_DISPLAY" ./kloak
```

Also, on a side note - kloak only targets wlroots compositors since it uses several `zwlr-*` calls. Hyprland is no longer a wlroots compositor afaik, so whether kloak runs depends on whether Hyprland has implemented those specific calls.
