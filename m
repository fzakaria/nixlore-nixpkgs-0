From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] isabelle: 2025-2 -> 2026
Date: Thu, 29 Oct 2026 11:54:41 +0000
Message-ID: <579996.c6495952370@nixpkgs.nixlore.dev>
In-Reply-To: <579996@nixpkgs.nixlore.dev>
References: <579996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579996#issuecomment-6495952370
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this package needs sandbox=off on darwin.
darwin, sandbox=relaxed
```
isabelle> Building HOL heap
isabelle> Started at Thu Oct 29 11:23:41 GMT 2026 (polyml-for-isabelle-2026_aarch64-darwin on NixMac)
isabelle> ISABELLE_TOOL_JAVA_OPTIONS="-Djava.awt.headless=true -Xms512m -Xmx4g -Xss16m"
isabelle> ISABELLE_BUILD_OPTIONS=""
isabelle> 
isabelle> ML_PLATFORM="aarch64-darwin"
isabelle> ML_HOME="/nix/store/25nvb9dj19qx56c40ijnckwhnfmvi00y-polyml-for-isabelle-2026/bin"
isabelle> ML_SYSTEM="polyml-for-isabelle-2026"
isabelle> ML_OPTIONS="--minheap 1000"
isabelle> 
isabelle> Session Pure/Pure
isabelle> Session Misc/Tools
isabelle> Session HOL/HOL (main)
isabelle> Building Pure ...
isabelle> *** I/O error: Operation not permitted
```
