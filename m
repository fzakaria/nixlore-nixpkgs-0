From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] {darwin.*,overrideSDK}: convert compatibility stubs to throws
Date: Sat, 16 Aug 2025 02:26:30 +0000
Message-ID: <429387.rc2280144366@nixpkgs.nixlore.dev>
In-Reply-To: <429387.rc2258425227@nixpkgs.nixlore.dev>
References: <429387@nixpkgs.nixlore.dev> <429387.rc2258425227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429387#discussion_r2280144366
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/platform-notes.chapter.md b/doc/stdenv/platform-notes.chapter.md
> @@ -236,8 +236,8 @@ If your package is a compiler or language, and you’re not sure, ask @NixOS/dar
>  
>  You may see references to `darwin.apple_sdk.frameworks`.
>  This is the legacy SDK pattern, and it is being phased out.
> -All packages in `darwin.apple_sdk`, `darwin.apple_sdk_11_0`, and `darwin.apple_sdk_12_3` are stubs that do nothing.
> -If your derivation references them, you can delete them. The default SDK should be enough to build your package.
> +All packages in `darwin.apple_sdk`, `darwin.apple_sdk_11_0`, and `darwin.apple_sdk_12_3` have been removed.
> +If your derivation references them, you should delete them. The default SDK should be enough to build your package.

No, no: I think if you haven’t updated your derivation throughout an entire release cycle of warnings you should delete your code.

(Done, with slightly different wording.)
