From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pinocchio: 3.7.0 -> 3.8.0
Date: Mon, 29 Sep 2025 23:02:49 +0000
Message-ID: <444035.c3349328895@nixpkgs.nixlore.dev>
In-Reply-To: <444035@nixpkgs.nixlore.dev>
References: <444035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444035#issuecomment-3349328895
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That issue is fixed in the new release of crocoddyl.

But this PR need more work to activate to activate BUILD_STANDALONE_PYTHON_INTERFACE and fix dependency chain example-robot-data -> pinocchio -> python3Packages.pinocchio -> python3Packages.example-robot-data. And I can't push here. So I'll push this commit in another PR instead.
