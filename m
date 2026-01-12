From: "Chaostheorie" <Chaostheorie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-25.11] harfbuzz: apply patch for CVE-2026-22693
Date: Mon, 12 Jan 2026 09:31:22 +0000
Message-ID: <479287.c3737624978@nixpkgs.nixlore.dev>
In-Reply-To: <479287@nixpkgs.nixlore.dev>
References: <479287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479287#issuecomment-3737624978
X-GitHub-Login: Chaostheorie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building this PR at the moment causes a rebuild of python on my host, it will take a while to verify it. It can be merged though, as the patch itself does not seem to be version specific (25.11 is on 12.1.0 and the original PR was against 12.3.0).

Edit: build failed as an intermediate dependency did not want to build. I will wait on hydra to build this
