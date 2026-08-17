From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.unittestCheckHook: make discover optional
Date: Mon, 17 Aug 2026 18:20:35 +0000
Message-ID: <550521.rc3797799561@nixpkgs.nixlore.dev>
In-Reply-To: <550521.patch.9f90bb0e193d@nixpkgs.nixlore.dev>
References: <550521@nixpkgs.nixlore.dev> <550521.patch.9f90bb0e193d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550521#discussion_r3797799561
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/hooks/unittest-check-hook.sh b/pkgs/development/interpreters/python/hooks/unittest-check-hook.sh
> @@ -10,11 +10,16 @@ unittestCheckPhase() {
>      local -a flagsArray=()
>  
>      # Compatibility layer to the obsolete unittestFlagsArray

Sorry for not noticing earlier.

Why is the use of `unittest discover` a compatibility layer to the obsolete `unittestFlagsArray`?

I remember when I added this comment, it was for the line `eval "flagsArray+=(${unittentFlagsArray[*]-})"`.
