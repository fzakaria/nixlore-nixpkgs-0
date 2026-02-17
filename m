From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: replace `lib.trivial.version` with `lib.trivial.release`
Date: Tue, 17 Feb 2026 19:21:51 +0000
Message-ID: <490978.c3916657235@nixpkgs.nixlore.dev>
In-Reply-To: <490978@nixpkgs.nixlore.dev>
References: <490978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490978#issuecomment-3916657235
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uh, sorry, skimmed this PR too quickly while tired and ended up pinging RMs on an RM PR 😅

Granted that we need to avoid rebuilds now, so this makes sense. But going forward on `staging`, if we need a version for these internal packages, maybe we should just set `version = "0";` or `version = "1";` to avoid any future churn?
