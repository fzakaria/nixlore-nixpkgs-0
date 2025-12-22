From: "jakubrpawlowski" <jakubrpawlowski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] love: fix segfault on Darwin by using CMake build
Date: Mon, 22 Dec 2025 15:46:13 +0000
Message-ID: <473153.c3682631530@nixpkgs.nixlore.dev>
In-Reply-To: <473153@nixpkgs.nixlore.dev>
References: <473153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473153#issuecomment-3682631530
X-GitHub-Login: jakubrpawlowski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the feedback! I've simplified the cmake configuration - it now uses cmake's automatic configurePhase instead of a custom one.

Regarding using CMake on all platforms: I haven't tested on Linux yet (only tested on aarch64-darwin / M1 Max). The benefit would be simpler code with no platform-specific logic. 

Do you think it's worth trying? I'd be happy to update the PR to use CMake everywhere if you think that's the better approach.
