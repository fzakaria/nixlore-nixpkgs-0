From: "nullcopy" <nullcopy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/luksroot: Backup Yubikey invalidated after first boot
Date: Mon, 23 Mar 2026 05:28:35 +0000
Message-ID: <499289.c4108106578@nixpkgs.nixlore.dev>
In-Reply-To: <499289@nixpkgs.nixlore.dev>
References: <499289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/499289#issuecomment-4108106578
X-GitHub-Login: nullcopy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've proposed a change to the luksroot module to address this and other related issues: https://github.com/NixOS/nixpkgs/pull/499335

I've also created some helper scripts for anyone that wants to quickly setup a system using the module and test Yubikey based FDE: https://github.com/nullcopy/ykluks-tools.git
