From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] osu-lazer{,-bin}: 2026.418.0 -> 2026.425.0
Date: Mon, 27 Apr 2026 14:33:33 +0000
Message-ID: <511950.c4327826402@nixpkgs.nixlore.dev>
In-Reply-To: <511950@nixpkgs.nixlore.dev>
References: <511950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511950#issuecomment-4327826402
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > First bad commit is https://github.com/NixOS/nixpkgs/commit/bfc94a6c9e64bffc75e3d936413209c42b3b7923, cc @corngood
> 
> So I should be able to reproduce this just by fetching deps on master for this package?

Yes, running `$(nix build -f . osu-lazer.fetch-deps --print-out-paths)` should create a diff in deps.json with added dependencies, building the package should fail.
(I updated another dotnet package `opentabletdriver` that went smoothly, so this issue probably only affects a few packages.)
