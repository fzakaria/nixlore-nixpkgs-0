From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc963: drop
Date: Sun, 07 Sep 2025 09:09:18 +0000
Message-ID: <440410.c3263608809@nixpkgs.nixlore.dev>
In-Reply-To: <440410@nixpkgs.nixlore.dev>
References: <440410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440410#issuecomment-3263608809
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I also bootstrapped x86_64-darwin and i686-linux successfully for both 9.8.4 and 9.10.2.

Ah, I need to correct myself - I misremembered which build I started yesterday. x86_64-darwin works fine, yes.

But i686-linux fails to build this way. The build I ran last was on the commit before, to confirm it worked there. It does. But with this change, it now fails to build hadrian with:
```
<no location info>: error:
    duplicate label L7133701809754965257 in graph
CallStack (from HasCallStack):
  error, called at compiler/GHC/Cmm/Dataflow/Graph.hs:70:13 in ghc-9.8.4-9e4c:GHC.Cmm.Dataflow.Graph
```
