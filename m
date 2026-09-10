From: "alfarelcynthesis" <alfarelcynthesis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tauon: prefer upstream executable name
Date: Thu, 10 Sep 2026 13:01:30 +0000
Message-ID: <561757.r5167392918@nixpkgs.nixlore.dev>
In-Reply-To: <561757@nixpkgs.nixlore.dev>
References: <561757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561757#pullrequestreview-5167392918
X-GitHub-Login: alfarelcynthesis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

~~In light of the desktop entry next update preferring `tauon`, I think it would be better to not change `mainProgram` (for only a single version).
It _really_ shouldn't matter, but no reason to break anyone doing things wrong twice unnecessarily.~~

I'll swap/remove the symlink next update if necessary, so that part of the patch should be fine for now.

~~Might be best to edit the PR/commit name again too, to something more directly about fixing the desktop entry again, but up to you tbh.~~

Sorry for the back and forth :(
