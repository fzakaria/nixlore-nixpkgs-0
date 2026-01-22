From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] stalwart-mail: rename to stalwart; nixos/stalwart-mail: move to stalwart
Date: Thu, 22 Jan 2026 07:23:50 +0000
Message-ID: <481815.rc2715641030@nixpkgs.nixlore.dev>
In-Reply-To: <481815.rc2706721485@nixpkgs.nixlore.dev>
References: <481815@nixpkgs.nixlore.dev> <481815.rc2706721485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481815#discussion_r2715641030
X-GitHub-Login: Pandapip1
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

I'm inclined to view this as a `nix search` bug/missing feature/quirk we shouldn't be working around. https://github.com/NixOS/nix/issues/3868 seems to be the best avenue.
