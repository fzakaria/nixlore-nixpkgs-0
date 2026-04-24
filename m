From: "flupke" <flupke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] moon: 2.3.2 -> 2.4.6
Date: Fri, 24 Apr 2026 11:03:55 +0000
Message-ID: <512794.rc3137253131@nixpkgs.nixlore.dev>
In-Reply-To: <512794.rc3137021876@nixpkgs.nixlore.dev>
References: <512794@nixpkgs.nixlore.dev> <512794.rc3137021876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512794#discussion_r3137253131
X-GitHub-Login: flupke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/moon/package.nix b/pkgs/by-name/mo/moon/package.nix
> @@ -35,6 +36,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      pkg-config
>      installShellFiles
>      writableTmpDirAsHomeHook
> +    protobuf

It's only required at build time: https://github.com/moonrepo/moon/blob/master/crates/daemon-proto/build.rs
