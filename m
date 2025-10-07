From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cc-wrapper: add support for `libcxxhardeningfast` & `libcxxhardeningextensive` hardening flags
Date: Tue, 07 Oct 2025 13:40:17 +0000
Message-ID: <442945.rc2410681279@nixpkgs.nixlore.dev>
In-Reply-To: <442945.patch.2a45fd103974@nixpkgs.nixlore.dev>
References: <442945@nixpkgs.nixlore.dev> <442945.patch.2a45fd103974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442945#discussion_r2410681279
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/variants.nix b/pkgs/top-level/variants.nix
> @@ -165,6 +165,7 @@ self: super: {
>                "nostrictaliasing"
>                "pacret"
>                "glibcxxassertions"
> +              "libcxxhardeningfast"

This is worth the price of admission, I think.
