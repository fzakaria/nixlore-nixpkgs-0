From: "XYenon" <XYenon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/whois: init module
Date: Tue, 24 Mar 2026 03:56:04 +0000
Message-ID: <502911.rc2978840576@nixpkgs.nixlore.dev>
In-Reply-To: <502911.patch.7cc3f54c2fd4@nixpkgs.nixlore.dev>
References: <502911@nixpkgs.nixlore.dev> <502911.patch.7cc3f54c2fd4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502911#discussion_r2978840576
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2605.section.md b/nixos/doc/manual/release-notes/rl-2605.section.md
> @@ -82,6 +82,8 @@
>  
>  - [tabbyAPI](https://github.com/theroyallab/tabbyAPI), the official OpenAI compatible API server for Exllama. Available as [services.tabbyapi](#opt-services.tabbyapi.enable).
>  
> +- [whois](https://packages.qa.debian.org/w/whois.html), an intelligent WHOIS client. Available as `programs.whois`.

Why use a Debian package tracker link here? I see it's a Debian project, but maybe the code repo link https://github.com/rfc1036/whois or https://salsa.debian.org/md/whois is more appropriate to use here.
