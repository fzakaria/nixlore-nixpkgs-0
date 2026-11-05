From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avd-fw: 0.1 -> 0.2
Date: Thu, 05 Nov 2026 05:49:16 +0000
Message-ID: <581622.c6650815044@nixpkgs.nixlore.dev>
In-Reply-To: <581622@nixpkgs.nixlore.dev>
References: <581622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581622#issuecomment-6650815044
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The mechanism needs a kernel with [AsahiLinux/linux@faf8d12](https://github.com/AsahiLinux/linux/commit/faf8d1233a82cff11182dc7e83bcdd356f5feb83) to read from the right location, or we need to cherry-pick some compat patches into avd-fw as fedora did: https://forge.fedoraproject.org/asahi/avd-fw
> 
> Maybe easier to just wait this out for now.

This has been tagged since. I was able to verify the functionality with https://github.com/nix-community/nixos-apple-silicon/pull/578
