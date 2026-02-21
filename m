From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] katawa-shoujo-re-engineered: compile rpy files in the build phase
Date: Sat, 21 Feb 2026 03:27:42 +0000
Message-ID: <490290.r3834958916@nixpkgs.nixlore.dev>
In-Reply-To: <490290@nixpkgs.nixlore.dev>
References: <490290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490290#pullrequestreview-3834958916
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

code looks good other than the nit
game builds, runs and plays fine

i seem to be having heavy memory leaks during cutscenes (~350MB/s), however this is independent of the game being pre-compiled or not, so not an issue with this pr but probably a renpy or ksre upstream bug

Reviewed-by: quantenzitrone <quantenzitrone@users.noreply.github.com>
