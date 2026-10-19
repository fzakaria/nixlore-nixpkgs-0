From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] libcec: fix pythonSupport
Date: Mon, 19 Oct 2026 21:37:05 +0000
Message-ID: <573303.c6277928819@nixpkgs.nixlore.dev>
In-Reply-To: <573303@nixpkgs.nixlore.dev>
References: <573303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573303#issuecomment-6277928819
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 Coming back to this PR after about a week, the `pythonImportsCheck` in pycec should've caught the issue @psmedianator ran into, but the way the hook is currently designed, it doesn't.

Ideally `pythonImportsCheckPhase` should be refactored to address the inconsistency, but I don't really have the bandwidth to work on that right now (and if I did, it shouldn't be coupled with this PR).

Is there anything else that'd be a concern before merging this fix for libcec?
