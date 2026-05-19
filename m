From: "marienz" <marienz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Incorrect Documentation: What happens during a system switch?
Date: Tue, 19 May 2026 12:00:49 +0000
Message-ID: <521855.c4487503080@nixpkgs.nixlore.dev>
In-Reply-To: <521855@nixpkgs.nixlore.dev>
References: <521855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/521855#issuecomment-4487503080
X-GitHub-Login: marienz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like switch-to-configuration-ng does these things ([reexecute](https://github.com/NixOS/nixpkgs/blob/76364d19d0a4a02cce1cab8006c84aaf649b7f6d/pkgs/by-name/sw/switch-to-configuration-ng/src/main.rs#L2190), [reset_failed](https://github.com/NixOS/nixpkgs/blob/76364d19d0a4a02cce1cab8006c84aaf649b7f6d/pkgs/by-name/sw/switch-to-configuration-ng/src/main.rs#L2209-L2212)).

(...by talking to systemd over dbus, not by executing systemctl: those docs looks like they haven't changed much since the switch from switch-to-configuration to switch-to-configuration-ng in 24.11)
