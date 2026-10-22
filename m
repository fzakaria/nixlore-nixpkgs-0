From: "BatteredBunny" <BatteredBunny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keepassxc: 2.7.12 -> 2.8.0
Date: Thu, 22 Oct 2026 08:58:05 +0000
Message-ID: <577117.rc4346406134@nixpkgs.nixlore.dev>
In-Reply-To: <577117.patch.a3c381642667@nixpkgs.nixlore.dev>
References: <577117@nixpkgs.nixlore.dev> <577117.patch.a3c381642667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577117#discussion_r4346406134
X-GitHub-Login: BatteredBunny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ke/keepassxc/package.nix b/pkgs/by-name/ke/keepassxc/package.nix
> @@ -168,28 +151,23 @@ stdenv.mkDerivation (finalAttrs: {
>      curl

Seems like curl is unused 
https://github.com/keepassxreboot/keepassxc/commit/056bbaa92169152ca96466615b1cd77a272998c6#diff-0504d0e7dcab5a47554075f2e367bcc14ca3eaff1148c90d096ddb233d098c18L31-L192
