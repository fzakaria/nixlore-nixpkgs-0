From: "JuliusFreudenberger" <JuliusFreudenberger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: teleport: tsh hardcodes nix store path in kube config
Date: Thu, 27 Nov 2025 13:34:06 +0000
Message-ID: <465569.c3585896701@nixpkgs.nixlore.dev>
In-Reply-To: <465569@nixpkgs.nixlore.dev>
References: <465569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/465569#issuecomment-3585896701
X-GitHub-Login: JuliusFreudenberger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for the bug report. This change was introduced in #459275, where I asked for feedback on this exact topic. I do not have a kubernetes setup, so I couldn't test if a regression is present there.
We progressed with merging, as the version update was necessary for security purposes.

Are you capable and willing to assist in testing patches? The former patch does no longer apply, so a new one has to be written for this. I can try to do this, but I cannot promise anything on this front.
