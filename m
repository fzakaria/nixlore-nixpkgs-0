From: "LashaKamadadze" <LashaKamadadze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sable-next-unwrapped, sable-next: init at 26.12.2
Date: Mon, 09 Nov 2026 12:58:57 +0000
Message-ID: <577286.c6740644984@nixpkgs.nixlore.dev>
In-Reply-To: <577286@nixpkgs.nixlore.dev>
References: <577286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577286#issuecomment-6740644984
X-GitHub-Login: LashaKamadadze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@hesiod bumped to 2.3.8 and renamed my maintainer handle to lowercase (lashakamadadze).

since 2.3.5 noise suppression uses RNNoise from the pnpm deps. deepfilternet.nix and the FOD are gone. 
I also set SABLE_FOSS=1(same as upstream), which turns off the sourcemaps, the output went from 91 MB to 42 MB. built and tested on x86_64-linux, login, history and a call all work.

@fugidev @bartoostveen @twoneis your approvals were on 2.3.1, could you take another look when you have time?
