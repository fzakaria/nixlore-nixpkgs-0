From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildDotnetModule: dotnetConfigureHook fails if packages.lock.json files were generated without `--runtime` flag
Date: Wed, 22 Oct 2025 14:52:15 +0000
Message-ID: <454432.c3432776843@nixpkgs.nixlore.dev>
In-Reply-To: <454432@nixpkgs.nixlore.dev>
References: <454432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/454432#issuecomment-3432776843
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> However, this will fail if packages.lock.json was created without --runtime flag. For example:

How are you generating it exactly?  Really it should match way you're restoring it.  `fetch-deps` will run `configurePhase`.
