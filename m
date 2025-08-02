From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] ubootAppleM1: init at 2025.07
Date: Sat, 02 Aug 2025 18:02:51 +0000
Message-ID: <430267.c3146645875@nixpkgs.nixlore.dev>
In-Reply-To: <430267@nixpkgs.nixlore.dev>
References: <430267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430267#issuecomment-3146645875
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removed m1n1 from closure, after reviewing what's being done in nixos-apple-silicon we don't have to concatenate m1n1 at this stage and can do it later in a nixos module. 

For my own testing purposes, I have created a testing branch of the current nixos-apple-silicon with this patch applied ontop of a testing nixos-unstable branch for easier testing, no other changes were made other than using this uboot and the patched nixos-unstable.

- https://github.com/normalcea/nixos-apple-silicon/tree/testing-upstream-uboot
- https://github.com/normalcea/nixpkgs/tree/nixos-unstable-with-uboot

I have tested this and I was able to boot on my Apple MBA 2020.
