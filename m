From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] losslesscut: build against electron_42
Date: Fri, 29 May 2026 08:17:48 +0000
Message-ID: <525383.rc3323060632@nixpkgs.nixlore.dev>
In-Reply-To: <525383.rc3322559627@nixpkgs.nixlore.dev>
References: <525383@nixpkgs.nixlore.dev> <525383.rc3322559627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525383#discussion_r3323060632
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/losslesscut/package.nix b/pkgs/by-name/lo/losslesscut/package.nix
> @@ -4,7 +4,7 @@
>    stdenv,
>    yarn-berry_4,
>    nodejs_24,
> -  electron_39,
> +  electron_42,

How about using `electron` directly?
