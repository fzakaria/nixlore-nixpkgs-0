From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wiredtiger: 3.2.1 -> 11.3.1
Date: Mon, 08 Dec 2025 18:32:12 +0000
Message-ID: <438117.rc2599706860@nixpkgs.nixlore.dev>
In-Reply-To: <438117.patch.67f6cbc0c06b@nixpkgs.nixlore.dev>
References: <438117@nixpkgs.nixlore.dev> <438117.patch.67f6cbc0c06b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438117#discussion_r2599706860
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/wiredtiger/package.nix b/pkgs/by-name/wi/wiredtiger/package.nix
> @@ -2,83 +2,60 @@
> [...]
> -
> -  optLz4 = shouldUsePkg lz4;
> -  optSnappy = shouldUsePkg snappy;
> -  optZlib = shouldUsePkg zlib;
> -  optBzip2 = shouldUsePkg bzip2;
> -  optDb = shouldUsePkg db;
> -  optGperftools = shouldUsePkg gperftools;
> -  optLeveldb = shouldUsePkg leveldb;

I am so glad we removed this hack.
