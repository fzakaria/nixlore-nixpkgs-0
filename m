From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: 257.7 -> 257.8
Date: Thu, 07 Aug 2025 17:51:01 +0000
Message-ID: <431789.c3165186511@nixpkgs.nixlore.dev>
In-Reply-To: <431789@nixpkgs.nixlore.dev>
References: <431789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431789#issuecomment-3165186511
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can always use the `git merge-base origin/master origin/staging` to get the merge base between staging and master, then branch your updates from there. That way you get hydra builds for all dependencies to whatever you change, while still being able to target staging with your PR. Pushing untested PRs (without even a build) is not really an efficient use of reviewer time...
