From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/utils: Add support for LoadCredential= with genJqSecretsReplacementSnippet
Date: Thu, 06 Nov 2025 19:41:38 +0000
Message-ID: <453185.c3499100078@nixpkgs.nixlore.dev>
In-Reply-To: <453185@nixpkgs.nixlore.dev>
References: <453185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453185#issuecomment-3499100078
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sorry for taking so long. The two commits should be squashed so everything evaluates correctly at every commit.

Definitely, will do that later.

> How about adding a new `genJqSecretsReplacement` function and setting
> ```nix
> genJqSecretsReplacementSnippet = set: output: (genJqSecretsReplacement { } set output).script
> ```
> so that existing NixOS modules don't have to be changed at all?

Sure, sounds good to me

> Also, do you mind implementing this for Immich or should I push a commit to your branch doing so?

Do we want to have that in this PR? I think it would be a bit cleaner to add this to immich in a separate PR (which I can do if you like)
