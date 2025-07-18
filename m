From: "deftdawg" <deftdawg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kiro: init at 0.2.13
Date: Fri, 18 Jul 2025 00:31:07 +0000
Message-ID: <425607.c3086073643@nixpkgs.nixlore.dev>
In-Reply-To: <425607@nixpkgs.nixlore.dev>
References: <425607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425607#issuecomment-3086073643
X-GitHub-Login: deftdawg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't think this package can be merged into nixpkgs considering it seemingly abuses an oversight by the copyright holders and bypasses the waitlist. If this gets patched, then we have a source invalidation.

Given the issue on their GitHub issues was triaged as a feature and there was no waitlist when this PR was opened yesterday, I'm inclined to believe the authors do want their software distributed.

Are we sure this bypasses the waitlist? Did you try it? I can't test it because I registered yesterday before there was a wait list, when opening the app it required me to complete an oauth registration prior to using it, that's actually where my PR broke (wouldn't call browser). If the authors aren't blocking new registrations at the OAuth registration step, the waitlist will be bypassed by anyone determined in very short order.
