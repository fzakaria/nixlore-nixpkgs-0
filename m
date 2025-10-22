From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] servo: 0-unstable-2025-07-30 -> 0.0.1-unstable-2025-10-20
Date: Wed, 22 Oct 2025 20:42:10 +0000
Message-ID: <453957.rc2453305724@nixpkgs.nixlore.dev>
In-Reply-To: <453957.rc2451890028@nixpkgs.nixlore.dev>
References: <453957@nixpkgs.nixlore.dev> <453957.rc2451890028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453957#discussion_r2453305724
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/servo/package.nix b/pkgs/by-name/se/servo/package.nix
> @@ -159,7 +173,6 @@ rustPlatform.buildRustPackage {
>    };
>  
>    meta = {

Also, I just want to note that Servo was originally [packaged as part of SoN](https://github.com/ngi-nix/ngipkgs/issues/318#issuecomment-2313407663) (which [I even reviewed](https://github.com/NixOS/nixpkgs/pull/337781#pullrequestreview-2299852413)) and the only reason why the NGI team wasn't added at the time was because it didn't exist by then.
