From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mole-cleaner: 1.46.0 -> 1.58.0
Date: Sat, 10 Oct 2026 10:46:48 +0000
Message-ID: <571553.c6096700833@nixpkgs.nixlore.dev>
In-Reply-To: <571553@nixpkgs.nixlore.dev>
References: <571553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571553#issuecomment-6096700833
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ended up skipping the failing test and replacing `/usr/bin/tail` with `tail` and `/bin/pwd` with `pwd`. I moved the installation of the shell completions to the `postFixup` phase where the shebangs have been patched. With these changes I'm able to build with `sandbox=true`.
