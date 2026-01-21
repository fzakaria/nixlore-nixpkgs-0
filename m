From: "kanashimia" <kanashimia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] stalwart-mail: rename to stalwart; nixos/stalwart-mail: move to stalwart
Date: Wed, 21 Jan 2026 16:41:14 +0000
Message-ID: <481815.rc2713414089@nixpkgs.nixlore.dev>
In-Reply-To: <481815.rc2706721485@nixpkgs.nixlore.dev>
References: <481815@nixpkgs.nixlore.dev> <481815.rc2706721485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481815#discussion_r2713414089
X-GitHub-Login: kanashimia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stalwart/package.nix b/pkgs/by-name/st/stalwart/package.nix
> @@ -181,20 +185,20 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
> +    tests.stalwart = nixosTests.stalwart;
>    };
>  
>    meta = {
> -    description = "Secure & Modern All-in-One Mail Server (IMAP, JMAP, SMTP)";
> -    homepage = "https://github.com/stalwartlabs/mail-server";
> -    changelog = "https://github.com/stalwartlabs/mail-server/blob/main/CHANGELOG.md";
> +    description = "Secure, modern, and all-in-one mail & collaboration server fluent in IMAP, JMAP, SMTP, CalDAV, CardDAV, and WebDAV";

Having keywords in description makes it easier to search for with `nix search`
