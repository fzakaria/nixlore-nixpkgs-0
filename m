From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: swift on darwin
Date: Sun, 25 Jan 2026 14:20:07 +0000
Message-ID: <483584.c3796732786@nixpkgs.nixlore.dev>
In-Reply-To: <483584@nixpkgs.nixlore.dev>
References: <483584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/483584#issuecomment-3796732786
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did a `git bisect` and this build error seems to have been introduced by #479279; that is, `nix-build -A swift` fails on 701f311414c3fecbddf6d9c4457d87e467e760ed but succeeds on 70801e06d9730c4f1704fbd3bbf5b8e11c03a2a7. @vcunat do you happen to know which part of that staging PR might be the cause?
