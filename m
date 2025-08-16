From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netdata: 2.5.3 -> 2.6.2
Date: Sat, 16 Aug 2025 16:47:37 +0000
Message-ID: <426186.rc2280503265@nixpkgs.nixlore.dev>
In-Reply-To: <426186.patch.8e3491d2c36f@nixpkgs.nixlore.dev>
References: <426186@nixpkgs.nixlore.dev> <426186.patch.8e3491d2c36f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426186#discussion_r2280503265
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/netdata/default.nix b/pkgs/tools/system/netdata/default.nix
> @@ -49,22 +49,23 @@
>    withEbpf ? false,
>    withIpmi ? (stdenv.hostPlatform.isLinux),

The brackets here in all inputs are not required.
