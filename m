From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] stalwart-mail: rename to stalwart; nixos/stalwart-mail: move to stalwart
Date: Tue, 20 Jan 2026 04:34:05 +0000
Message-ID: <481815.rc2706721485@nixpkgs.nixlore.dev>
In-Reply-To: <481815.patch.dbdc4b8d6ef8@nixpkgs.nixlore.dev>
References: <481815@nixpkgs.nixlore.dev> <481815.patch.dbdc4b8d6ef8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481815#discussion_r2706721485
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

```suggestion
    description = "Secure, modern, all-in-one mail and collaboration server";
```

Nit: while there aren't strict guidelines (at least, that I can remember), this seems pretty long for the short description. How about this?
