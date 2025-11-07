From: "xokdvium" <xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixVersions.git: 2.32pre20250919_07b96c1d -> 2.33pre20251107_479b6b73
Date: Fri, 07 Nov 2025 23:12:44 +0000
Message-ID: <459601.c3505327231@nixpkgs.nixlore.dev>
In-Reply-To: <459601@nixpkgs.nixlore.dev>
References: <459601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459601#issuecomment-3505327231
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar @sandydoo would it be possible for cachix's nix fork to stop piggybacking on `nixVersions.git`? I have a suspicion that the removal of `aws-sdk-cpp` from requirements now means that cachix's nix fork will be built without S3 support.
