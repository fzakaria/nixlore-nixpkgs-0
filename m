From: "ToasterUwU" <ToasterUwU@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lighthouse-steamvr: fix hash, target cli
Date: Sat, 08 Aug 2026 20:17:37 +0000
Message-ID: <549474.c5227942142@nixpkgs.nixlore.dev>
In-Reply-To: <549474@nixpkgs.nixlore.dev>
References: <549474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549474#issuecomment-5227942142
X-GitHub-Login: ToasterUwU
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Issue seems to be that the previous PR for the version update was never backported, but that backport wouldnt work on its own anymore because it would fail with the same issues as unstable did until this PR got merged.
Meaning that this requires a manual backport that includes both commits in one PR.

@bddvlpr Would you like to make that PR? Im happy to do it myself as well, just dont want to step on anyones toes so to say.
