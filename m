From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildDotnetModule: requite useRuntime for `--runtime` flag in configurePhase
Date: Fri, 28 Nov 2025 14:32:58 +0000
Message-ID: <464114.c3589552763@nixpkgs.nixlore.dev>
In-Reply-To: <464114@nixpkgs.nixlore.dev>
References: <464114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464114#issuecomment-3589552763
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I had hoped that the automated tests would be able to catch this.

Unfortunately there's no automated process for updating the dependencies.  It's usually just done in update scripts.  The only thing we have for doing it globally is `maintainers/scripts/update-dotnet-lockfiles.nix`.
