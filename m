From: "nicomem" <nicomem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/grist: gVisor error when using grist
Date: Sat, 26 Sep 2026 13:35:04 +0000
Message-ID: <567132.c5846697566@nixpkgs.nixlore.dev>
In-Reply-To: <567132@nixpkgs.nixlore.dev>
References: <567132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/567132#issuecomment-5846697566
X-GitHub-Login: nicomem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~It may be related to the fact that I have my `/` filesystem with the `noexec` option (`/nix` does not have `noexec` however)~
This still happens even when `/` does not have the `noexec` option
