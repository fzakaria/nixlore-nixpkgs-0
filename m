From: "vringar" <vringar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghidra: build sevenzipjbinding on aarch64-darwin
Date: Thu, 11 Jun 2026 20:28:40 +0000
Message-ID: <525313.rc3398968087@nixpkgs.nixlore.dev>
In-Reply-To: <525313.patch.71a06f539ce4@nixpkgs.nixlore.dev>
References: <525313@nixpkgs.nixlore.dev> <525313.patch.71a06f539ce4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525313#discussion_r3398968087
X-GitHub-Login: vringar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/ghidra/build.nix b/pkgs/tools/security/ghidra/build.nix
> @@ -15,6 +17,7 @@
>    ghidra-extensions,
>    python3,
>    python3Packages,
> +  zulu8,

We are using jdk21 for Ghidra, does sevenzipjbinding truly only support zulu and Java8? Why does OpenJDK not work and do newer version of zulu also fail?
