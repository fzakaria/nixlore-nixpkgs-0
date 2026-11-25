From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] liberaforms: init at 4.11.2; init NixOS module and test
Date: Wed, 25 Nov 2026 09:30:19 +0000
Message-ID: <568938.rc4692874549@nixpkgs.nixlore.dev>
In-Reply-To: <568938.patch.cc4c28a24e97@nixpkgs.nixlore.dev>
References: <568938@nixpkgs.nixlore.dev> <568938.patch.cc4c28a24e97@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568938#discussion_r4692874549
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
> @@ -10,7 +10,7 @@
> 
> -- Create the first release note entry in this section!
> +- [LiberaForms](https://liberaforms.org), a libre software tool for creating online forms. Available as [services.liberaforms](#opt-services.liberaforms.enable).

New package init and module inits are allowed to be backported to stable so we should not make people using nixos stable (26.11) wait for 6 months. We can have it for 26.11.
