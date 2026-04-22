From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/seerr: use lib.mkStateRevisionOption
Date: Wed, 22 Apr 2026 09:20:39 +0000
Message-ID: <509450.rc3122901253@nixpkgs.nixlore.dev>
In-Reply-To: <509450@nixpkgs.nixlore.dev>
References: <509450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509450#discussion_r3122901253
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/options.nix b/lib/options.nix
> @@ -375,6 +376,94 @@ rec {
>        // attrs
>      );
>  
> +  /**
> +    This is a function for defining per-module `stateVersion` options.

I suggest revising this doc comment structurally and grammar wise to follow our lib documentation conventions. 

Most importantly: Use present tense active voice and don't explain things upfront.

Beyond the current conventions I would recommend the following structures (roughly) make it easy for users to understand:

1. Intro (1 short sentence, describe what the function does, present tense, active voice) 

This function does XYZ.

2. Example.

Give a good example. This is what most users will look at first and how the function is commonly used. 

3. Explain most important things

4. If needed give another example. 

5. Explain the rest, cover edge cases & things to watch out as needed.
