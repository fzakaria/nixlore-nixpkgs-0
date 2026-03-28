From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: 10.2.2 -> 11.0.0
Date: Sat, 28 Mar 2026 19:01:21 +0000
Message-ID: <502485.rc3005187726@nixpkgs.nixlore.dev>
In-Reply-To: <502485.r4025899784@nixpkgs.nixlore.dev>
References: <502485@nixpkgs.nixlore.dev> <502485.r4025899784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502485#discussion_r3005187726
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/doubles.nix b/lib/systems/doubles.nix
> @@ -151,6 +151,9 @@ in
>    bigEndian = filterDoubles predicates.isBigEndian;
>    littleEndian = filterDoubles predicates.isLittleEndian;
>  
> +  _32bit = filterDoubles predicates.is32bit;
> +  _64bit = filterDoubles predicates.is64bit;

I believe you are meant to use the patterns functionality for complex cases instead; see below.
