From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pytorch-metric-learning: 2.8.1 -> 2.9.0
Date: Sat, 23 Aug 2025 21:49:13 +0000
Message-ID: <435625.c3217432677@nixpkgs.nixlore.dev>
In-Reply-To: <435625@nixpkgs.nixlore.dev>
References: <435625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435625#issuecomment-3217432677
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ## `nixpkgs-review` result
> 
> Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).
> 
> Command: `nixpkgs-review pr 435625` Commit: `00c2bcdbdd8c94c4b3a4c46b1b3cdbecca4fbfe3`
> ### `x86_64-linux`
> ❌ 4 packages failed to build:
> 
> 
> ✅ 10 packages built:
> 
> 
> Error logs: `x86_64-linux`

`*whisperx` packages are failing due to a `ctranslate2` upper bound. Not sure why `python313Packages.pyannote-audio` failed when `r-ryantm` built but seems fine now.
