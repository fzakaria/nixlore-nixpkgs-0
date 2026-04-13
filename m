From: "squat" <squat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.uncalled-for: init at 0.3.1
Date: Mon, 13 Apr 2026 14:44:55 +0000
Message-ID: <509506.c4237272728@nixpkgs.nixlore.dev>
In-Reply-To: <509506@nixpkgs.nixlore.dev>
References: <509506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509506#issuecomment-4237272728
X-GitHub-Login: squat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fabaff thanks for the pointer! I ended up adding `pytest-cov-stub` and `pytest-timeout` and that fixed it. `nixpkgs#nixpkgs-review pr 509506` runs cleanly now :tada:
