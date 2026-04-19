From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/pam: evaluation fails when AppArmor is enabled
Date: Sun, 19 Apr 2026 20:54:47 +0000
Message-ID: <511465.c4276798898@nixpkgs.nixlore.dev>
In-Reply-To: <511465@nixpkgs.nixlore.dev>
References: <511465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/511465#issuecomment-4276798898
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> May be unrelated but I got a log of `/etc/pam.d/gdm-fingerprint` symlink being removed.

This is expected as long as you don't have a fingerprint reader configured. The `gdm-fingerprint` file was erroneously created previously.
