From: "tomasriveral" <tomasriveral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] eilmeldung: init at 1.7.2
Date: Sun, 09 Aug 2026 17:03:20 +0000
Message-ID: <550571.c5232689639@nixpkgs.nixlore.dev>
In-Reply-To: <550571@nixpkgs.nixlore.dev>
References: <550571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550571#issuecomment-5232689639
X-GitHub-Login: tomasriveral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```

2026-08-09T16:09:46.5152770Z eilmeldung> stripping (with command strip and flags -S) in  /nix/store/bfwd95kn2x38q2v3s4kqs09ns9bwp6z7-eilmeldung-1.7.2/bin
2026-08-09T16:09:46.8353180Z eilmeldung> Running phase: installCheckPhase
2026-08-09T16:09:46.8413210Z eilmeldung> Executing versionCheckPhase
2026-08-09T16:09:46.8771810Z eilmeldung> Successfully managed to find version 1.7.2 in the output of the command /nix/store/bfwd95kn2x38q2v3s4kqs09ns9bwp6z7-eilmeldung-1.7.2/bin/eilmeldung --version
2026-08-09T16:09:46.8773030Z eilmeldung> eilmeldung 1.7.2
2026-08-09T16:09:46.8777170Z eilmeldung> Finished versionCheckPhase
2026-08-09T16:09:46.8777750Z eilmeldung> no Makefile or custom installCheckPhase, doing nothing
2026-08-09T16:09:49.7098400Z error: Cannot build '/nix/store/w36bfmj0qvgpcdnmk3yviq2p50ng0azm-review-shell.drv'.
2026-08-09T16:09:49.7099110Z        Reason: 1 dependency failed.
2026-08-09T16:09:49.7099650Z        Output paths:
2026-08-09T16:09:49.7100370Z          /nix/store/rzaxpsmcn1km89vfgs7jawwggrid0sbc-review-shell
2026-08-09T16:09:51.4371710Z 1 package failed to build:
2026-08-09T16:09:51.4375170Z tests.config-nix-unit
```

I find it really odd that this issue only happens on Darwin
