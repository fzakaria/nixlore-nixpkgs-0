From: "hellwolf" <hellwolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] echidna: 2.3.1 -> 2.3.2
Date: Mon, 06 Apr 2026 12:26:40 +0000
Message-ID: <507252.c4192237505@nixpkgs.nixlore.dev>
In-Reply-To: <507252@nixpkgs.nixlore.dev>
References: <507252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507252#issuecomment-4192237505
X-GitHub-Login: hellwolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 507252`
Commit: `e8e98386056955a912dde07b8fe1a5a77b209e31`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- echidna

---

Error logs: `x86_64-linux`

echidna
<pre>    |
419 |         AbiFunctionType       -&gt; AbiFunction &lt;$&gt; rElem (NE.fromList pregenAdds)
    |                                  ^^^^^^^^^^^

lib/Echidna/ABI.hs:419:69: error: [8;;https://errors.haskell.org/messages/GHC-83865GHC-838658;;]
    • Couldn&#x27;t match type ‘Addr’ with ‘ByteString’
      Expected: [ByteString]
        Actual: [Addr]
    • In the first argument of ‘NE.fromList’, namely ‘pregenAdds’
      In the first argument of ‘rElem’, namely ‘(NE.fromList pregenAdds)’
      In the second argument of ‘(&lt;$&gt;)’, namely
        ‘rElem (NE.fromList pregenAdds)’
    |
419 |         AbiFunctionType       -&gt; AbiFunction &lt;$&gt; rElem (NE.fromList pregenAdds)
    |                                                                     ^^^^^^^^^^

[14 of 49] Compiling Echidna.Types.Solidity ( lib/Echidna/Types/Solidity.hs, dist/build/Echidna/Types/Solidity.o, dist/build/Echidna/Types/Solidity.dyn_o )
[23 of 49] Compiling Echidna.Types.World ( lib/Echidna/Types/World.hs, dist/build/Echidna/Types/World.o, dist/build/Echidna/Types/World.dyn_o )
[24 of 49] Compiling Echidna.Utility  ( lib/Echidna/Utility.hs, dist/build/Echidna/Utility.o, dist/build/Echidna/Utility.dyn_o )
[47 of 49] Compiling Paths_echidna    ( dist/build/autogen/Paths_echidna.hs, dist/build/Paths_echidna.o, dist/build/Paths_echidna.dyn_o )</pre>
