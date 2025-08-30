From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: fix misnamed "tier1TargetPlatforms"
Date: Sat, 30 Aug 2025 15:52:20 +0000
Message-ID: <438589.c3239362382@nixpkgs.nixlore.dev>
In-Reply-To: <438589@nixpkgs.nixlore.dev>
References: <438589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438589#issuecomment-3239362382
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe it should just be `hostToolsPlatforms` or `hostPlatforms` or `platformsWithHostTools` or something? They necessarily must be target platforms to have host tools.
