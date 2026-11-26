From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libserial: init at 1.0.0-unstable-2025-09-02
Date: Thu, 26 Nov 2026 07:02:38 +0000
Message-ID: <570031.rc4704891568@nixpkgs.nixlore.dev>
In-Reply-To: <570031.patch.07018df306cd@nixpkgs.nixlore.dev>
References: <570031@nixpkgs.nixlore.dev> <570031.patch.07018df306cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570031#discussion_r4704891568
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libserial/package.nix b/pkgs/by-name/li/libserial/package.nix

IMO, I would use tag `1.0.0` and add each patch you submitted online with the `patches` attribute and a comment for each patch. You can use the `fetchpatch` fetcher to get them.
