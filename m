From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.ihp: pin to hasql 1.10
Date: Wed, 13 May 2026 13:24:16 +0000
Message-ID: <505221.c4441457462@nixpkgs.nixlore.dev>
In-Reply-To: <505221@nixpkgs.nixlore.dev>
References: <505221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505221#issuecomment-4441457462
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cherry-picked with additional fixes as 9c990e0af8a07d5c9a638d31053fb36d351ded8a.

ihp-ide still fails.

```
[37 of 38] Compiling Test.ServerSpec  ( Test/ServerSpec.hs, dist/build/tests/tests-tmp/Test/ServerSpec.o, dist/build/tests/tests-tmp/Test/ServerSpec.dyn_o )
[38 of 38] Compiling Main             ( Test/Main.hs, dist/build/tests/tests-tmp/Main.o, dist/build/tests/tests-tmp/Main.dyn_o )
Test/Main.hs:18:1: error: [GHC-87110]
    Could not find module ‘Test.IDE.ToolServer.MiddlewareSpec’.
    Use -v to see a list of the files searched for.
   |
18 | import qualified Test.IDE.ToolServer.MiddlewareSpec
   | ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

Test/Main.hs:19:1: error: [GHC-87110]
    Could not find module ‘Test.IDE.Logs.ControllerSpec’.
    Use -v to see a list of the files searched for.
   |
19 | import qualified Test.IDE.Logs.ControllerSpec
   | ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

error: builder for '/nix/store/f7hpzp3qjcm3sibdvp7sg77ys9nm7vr6-ihp-ide-1.5.0.drv' failed with exit code 1
```
