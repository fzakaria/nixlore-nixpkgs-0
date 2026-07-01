From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {vscode-extensions.Google.gemini-cli-vscode-ide-companion,gemini-cli,gemini-cli-bin}: add warning
Date: Wed, 01 Jul 2026 22:50:33 +0000
Message-ID: <522364.c4860653728@nixpkgs.nixlore.dev>
In-Reply-To: <522364@nixpkgs.nixlore.dev>
References: <522364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522364#issuecomment-4860653728
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now #537051 is merged, you'll need to inspect the stack trace, to see which package is depending on gemini-cli.

Once you've identified the the reverse dependency, you'll need to add a `meta.problems.removal` to it, too.

I don't think there's a consensus yet on how to phrase those "a transitive dependency of mine is marked for removal" problems, though.
