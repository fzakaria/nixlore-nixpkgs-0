From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/run0: persistentAuth does not seem to work
Date: Fri, 27 Nov 2026 21:12:13 +0000
Message-ID: <594271.c7228229664@nixpkgs.nixlore.dev>
In-Reply-To: <594271@nixpkgs.nixlore.dev>
References: <594271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/594271#issuecomment-7228229664
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, this issue again. Reported in my shim as https://github.com/GrimmTheShrimp/run0-sudo-shim/issues/12 before.
You may want to try the workaround posted in https://github.com/GrimmTheShrimp/run0-sudo-shim/issues/12#issuecomment-5561478522, and *maybe* we should upstream that to nixpkgs. cgroups v1 are mostly obsolete, i still don't understand what mullvad is thinking.
