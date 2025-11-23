From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildDotnetModule: requite useRuntime for `--runtime` flag in configurePhase
Date: Sun, 23 Nov 2025 00:26:05 +0000
Message-ID: <464114.c3567202376@nixpkgs.nixlore.dev>
In-Reply-To: <464114@nixpkgs.nixlore.dev>
References: <464114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464114#issuecomment-3567202376
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you explain what goes wrong with iceshrimp when the flag is passed?  We need to make sure this doesn't break fetch-deps for anything, as well as testing that everything builds.
