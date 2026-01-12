From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: change `format = "pyproject"/"other";` to `pyproject = true/false;`
Date: Mon, 12 Jan 2026 22:40:29 +0000
Message-ID: <479499.r3653012646@nixpkgs.nixlore.dev>
In-Reply-To: <479499@nixpkgs.nixlore.dev>
References: <479499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479499#pullrequestreview-3653012646
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm curious about the change in `pkgs/development/tools/continuous-integration/buildbot/master.nix` 🤔 
Why `pyproject` need to be `inherited` in passthru?
