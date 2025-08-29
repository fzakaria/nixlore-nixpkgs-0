From: "MultisampledNight" <MultisampledNight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pynitrokey
Date: Fri, 29 Aug 2025 21:48:37 +0000
Message-ID: <438287.c3238362180@nixpkgs.nixlore.dev>
In-Reply-To: <438287@nixpkgs.nixlore.dev>
References: <438287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/438287#issuecomment-3238362180
X-GitHub-Login: MultisampledNight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From a cursory glance; https://github.com/Nitrokey/pynitrokey/commit/0c2c04070d70dee0b5afd105a0ed8db05ecfe0be#diff-f53a023eedfa3fbf2925ec7dc76eecdc954ea94b7e47065393dbad519613dc89R289 in pynitrokey updated click from 8.1.8 to 8.2.1. nixpkgs unstable (and master), however, are still at 8.1.8 -- https://github.com/NixOS/nixpkgs/pull/425929 updated 8.1.8 → 8.2.1, 0cd08cff360ff859df792ded15a48f0aa9566fda reverted the update due to breaking `ptyohn3Packages.celery`. (When looking for those commits, note that they were contained within the `python-updates` branch -- both never reached master.)

Would be interesting to know if the celery blockage has been lifted by now.
