From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] erlang-language-platform: update script with OTP version support
Date: Thu, 14 Aug 2025 19:43:54 +0000
Message-ID: <432544.r3121912419@nixpkgs.nixlore.dev>
In-Reply-To: <432544@nixpkgs.nixlore.dev>
References: <432544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432544#pullrequestreview-3121912419
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks for fixing the update script.

Eventually it would be nice to build from source, and then probably embed this inside beamPackages. For now, those wanting a different erlang version will need to use an override.

```nix 
erlang-language-platform.override { erlang = erlang_28; } 
```

Verified across aarch64-linux, x86_64-linux and aarch64-darwin for default erlang. Also aarch64-darwin for erlang_28.

Reviewed-by: adamcstephens <adamcstephens@users.noreply.github.com>
