From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] cudaPackages_{11,12_0,12_1,12_2,12_3,12_4,12_5}: drop
Date: Fri, 22 Aug 2025 14:22:01 +0000
Message-ID: <434827.c3214551808@nixpkgs.nixlore.dev>
In-Reply-To: <434827@nixpkgs.nixlore.dev>
References: <434827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434827#issuecomment-3214551808
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, sorry about that; I messed up removing the obsolete version conditionals. I tried to verify that the derivation hash of `cudaPackages` stuff didn’t change, but apparently my test omitted `cutensor`. This should trigger very few rebuilds now , but another `nixpkgs-review` check would be great.

Perhaps `cudatoolkit-legacy-runfile` should be removed, since `cudatoolkit` itself seems due for removal and the runfile‐based version doesn’t work? (Do NVIDIA still even ship runfiles?)
