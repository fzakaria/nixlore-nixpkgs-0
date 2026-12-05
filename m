From: "sotormd" <sotormd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/wayland: swaylock pam service added when any wayland session's module is enabled
Date: Sat, 05 Dec 2026 07:07:44 +0000
Message-ID: <597679.c7433897563@nixpkgs.nixlore.dev>
In-Reply-To: <597679@nixpkgs.nixlore.dev>
References: <597679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/597679#issuecomment-7433897563
X-GitHub-Login: sotormd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The sway and river modules add swaylock as a default package, so it makes sense to enable its PAM service when either of those programs is enabled. The second option should be ok, since it wouldn't introduce breaking changes for existing sway and river module users.
