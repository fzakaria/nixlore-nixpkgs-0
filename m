From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] texlive.withPackages: use new buildEnv (finalAttrs: ...), init texliveFullWithDocs
Date: Wed, 08 Apr 2026 21:19:16 +0000
Message-ID: <506700.c4209733056@nixpkgs.nixlore.dev>
In-Reply-To: <506700@nixpkgs.nixlore.dev>
References: <506700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506700#issuecomment-4209733056
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I modified the texdoc test to use `.overrideAttrs { withDocs = true; }`, so it will fail if the override does not work as intended.

Ah, I see. That's valid.

By "evaluation tests," I mean tests based on evaluation result instead of build outptus. `tests.overriding` (`pkgs/test/overriding.nix`) is a good example of such a test, and `tests.buildenv` (`pkgs/test/buildenv.nix`) also contains such kind of test cases.
