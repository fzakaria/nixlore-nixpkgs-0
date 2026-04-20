From: "Henry-Hiles" <Henry-Hiles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] matrix-continuwuity: 0.5.6 -> 0.5.7
Date: Mon, 20 Apr 2026 16:36:29 +0000
Message-ID: <510990.rc3112224919@nixpkgs.nixlore.dev>
In-Reply-To: <510990.rc3103943782@nixpkgs.nixlore.dev>
References: <510990@nixpkgs.nixlore.dev> <510990.rc3103943782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510990#discussion_r3112224919
X-GitHub-Login: Henry-Hiles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/matrix-continuwuity/package.nix b/pkgs/by-name/ma/matrix-continuwuity/package.nix
> @@ -23,47 +23,22 @@ let
> [...]
> -              (lib.cmakeBool "WITH_CORE_TOOLS" false)
> -              # we dont need to build rocksdb tests
> -              (lib.cmakeBool "WITH_TESTS" false)
> -              # we use rust-rocksdb via C interface and dont need C++ RTTI
> -              (lib.cmakeBool "USE_RTTI" false)
> -              (lib.cmakeBool "WITH_TRACE_TOOLS" false)
> -            ];
>            outputs = [ "out" ];

> It was needed in order to not make the build fail, interesting...

Outputs = out was needed? Let me double check upstream.
