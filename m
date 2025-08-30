From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_lib/types:_fix_either_lazy_value_regression_in_?= =?utf-8?q?case_of_non-matching_v=E2=80=A6?=
Date: Sat, 30 Aug 2025 15:10:16 +0000
Message-ID: <438558.c3239333292@nixpkgs.nixlore.dev>
In-Reply-To: <438558@nixpkgs.nixlore.dev>
References: <438558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438558#issuecomment-3239333292
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think i would also prefer tightening the either type. 
Agreed on error message isnt helpfull at all ;). 

Unfortunately some could argue that this behavior has become a "feature". This is equivalent to falling back to types.raw in either silently... 

It is pretty bad, and the fact that it is silent may have cause it to spread in the nix ecosystem. 

Maybe the proper fix is to make this a warning first
And folllow our feature deprecation lifecycle for lib.
Until then we need to maintain stability even if its bug stability...
