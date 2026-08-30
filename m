From: "EnovaMaker" <EnovaMaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtl_wmbus: activate doInstallCheck
Date: Sun, 30 Aug 2026 20:57:46 +0000
Message-ID: <558086.c5471214209@nixpkgs.nixlore.dev>
In-Reply-To: <558086@nixpkgs.nixlore.dev>
References: <558086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558086#issuecomment-5471214209
X-GitHub-Login: EnovaMaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 Built and tested on x86_64-linux (NixOS, Nix 2.35.1):

  - rtl-wmbus 1.1.0 builds cleanly from this PR — exit 0, no build failures.
  - The install check this PR enables runs and passes: `versionCheckHook`
    invokes `rtl_wmbus -V` during `installCheckPhase`.

  Note: I built the package directly rather than running the full
  `nixpkgs-review` report, so this covers `rtl-wmbus` itself and not any
  reverse dependencies.
