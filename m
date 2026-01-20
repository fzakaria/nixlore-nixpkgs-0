From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] stalwart-mail: rename to stalwart; nixos/stalwart-mail: move to stalwart
Date: Tue, 20 Jan 2026 22:07:37 +0000
Message-ID: <481815.rc2710242153@nixpkgs.nixlore.dev>
In-Reply-To: <481815.rc2706711813@nixpkgs.nixlore.dev>
References: <481815@nixpkgs.nixlore.dev> <481815.rc2706711813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481815#discussion_r2710242153
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2311.section.md b/nixos/doc/manual/release-notes/rl-2311.section.md
> @@ -982,9 +982,9 @@ Make sure to also check the many updates in the [Nixpkgs library](#sec-release-2
> [...]
>    [services.sitespeed-io](#opt-services.sitespeed-io.enable).
>  
> -- [stalwart-mail](https://stalw.art), an all-in-one email server (SMTP, IMAP,
> -  JMAP). Available as
> -  [services.stalwart-mail](#opt-services.stalwart-mail.enable).
> +- [stalwart](https://stalw.art), an all-in-one collaboration and email server (SMTP, IMAP,
> +  JMAP, CalDAV, CardDAV, WebDAV). Available as
> +  [services.stalwart](#opt-services.stalwart.enable).

Hm. I'd recommend just removing the link then. These changes should also be in their own commit (I'd suggest a commit message like `docs/release-notes: remove links to renamed services.stalwart-mail option`)

```suggestion
- [stalwart](https://stalw.art), an all-in-one email server (SMTP, IMAP,
  JMAP). Available as
  services.stalwart.
```
