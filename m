From: "midischwarz12" <midischwarz12@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosOptionsDoc: remove documentType arg
Date: Wed, 12 Nov 2025 00:52:30 +0000
Message-ID: <460247.rc2516294343@nixpkgs.nixlore.dev>
In-Reply-To: <460247.rc2516083126@nixpkgs.nixlore.dev>
References: <460247@nixpkgs.nixlore.dev> <460247.rc2516083126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460247#discussion_r2516294343
X-GitHub-Login: midischwarz12
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/make-options-doc/default.nix b/nixos/lib/make-options-doc/default.nix
> @@ -91,9 +91,7 @@
>    lib,
>    options,
>    transformOptions ? lib.id, # function for additional transformations of the options
> -  documentType ? "appendix",

Fair enough, I'll change this but keep it removed in any internal usage throughout nixpkgs.
