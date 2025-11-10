From: "autrimpo" <autrimpo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gonic: 0.18.0 -> 0.19.0
Date: Mon, 10 Nov 2025 20:21:53 +0000
Message-ID: <451920.rc2511863228@nixpkgs.nixlore.dev>
In-Reply-To: <451920.rc2508391957@nixpkgs.nixlore.dev>
References: <451920@nixpkgs.nixlore.dev> <451920.rc2508391957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451920#discussion_r2511863228
X-GitHub-Login: autrimpo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/gonic.nix b/nixos/modules/services/audio/gonic.nix
> @@ -10,6 +10,10 @@ let
>      mkKeyValue = lib.generators.mkKeyValueDefault { } " ";
>      listsAsDuplicateKeys = true;
>    };
> +  assertKey = key: {

Do you think it reasonable behavior to ask this question, given that
- it could have been part of the original review
- the PR has been stagnating for a month
- 25.11 branchoff is due in less than two weeks
- you did not confirm whether the assertion is used correctly, i.e., the thing you requested last time that is an actual technical issue?

There are no default values, because what even is a reasonable default value for a user music directory? Upstream has no default value either.

I would greatly appreciate if this PR did not suffer a death by thousand nitpicks.
