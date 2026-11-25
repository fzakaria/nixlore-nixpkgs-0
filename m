From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] liberaforms: init at 4.11.2; init NixOS module and test
Date: Wed, 25 Nov 2026 12:15:38 +0000
Message-ID: <568938.rc4694730760@nixpkgs.nixlore.dev>
In-Reply-To: <568938.rc4692874549@nixpkgs.nixlore.dev>
References: <568938@nixpkgs.nixlore.dev> <568938.rc4692874549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568938#discussion_r4694730760
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
> @@ -10,7 +10,7 @@
> 
> -- Create the first release note entry in this section!
> +- [LiberaForms](https://liberaforms.org), a libre software tool for creating online forms. Available as [services.liberaforms](#opt-services.liberaforms.enable).

Adding it to the 26.11 release before the actual backport feels weird to me. Imagine if we merge this PR but never backport. Then there would be an entry in the release notes but not an actual service.
