From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cassandra: fix
Date: Tue, 31 Mar 2026 20:42:26 +0000
Message-ID: <505432.rc3018297087@nixpkgs.nixlore.dev>
In-Reply-To: <505432.patch.966b542c68e7@nixpkgs.nixlore.dev>
References: <505432@nixpkgs.nixlore.dev> <505432.patch.966b542c68e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505432#discussion_r3018297087
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -8078,7 +8078,6 @@ with pkgs;
>      # Effective Cassandra 4.0.2 there is full Java 11 support
>      #  -- https://cassandra.apache.org/doc/latest/cassandra/new/java11.html
>      jre = pkgs.jdk11_headless;
> -    python = python3;

This shows that `...` should be removed from the inputs.
