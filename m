From: "0x57e11a" <0x57e11a@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/stalwart: update module for 0.16/1.0+
Date: Fri, 13 Nov 2026 08:11:39 +0000
Message-ID: <552103.rc4561072228@nixpkgs.nixlore.dev>
In-Reply-To: <552103.rc4559635883@nixpkgs.nixlore.dev>
References: <552103@nixpkgs.nixlore.dev> <552103.rc4559635883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552103#discussion_r4561072228
X-GitHub-Login: 0x57e11a
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/stalwart/stalwart.md b/nixos/modules/services/mail/stalwart/stalwart.md
> @@ -0,0 +1,235 @@
> [...]
> +              reportAddressUri = "mailto:postmaster";
> +              subAddressing = variant "Enabled" { };
> +
> +              dnsManagement = variant "Manual" { };
> +              certificateManagement = variant "Manual" { };
> +              dkimManagement = variant "Automatic" (
> +                let
> +                  days2millis = days: 90 * 24 * 60 * 60 * 1000;

i. how did i forget this. thank you so much lol
