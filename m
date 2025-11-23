From: "taranarmo" <taranarmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Julia_112-bin: 1.12.1 -> 1.12.3
Date: Sun, 23 Nov 2025 14:41:29 +0000
Message-ID: <464242.c3568026635@nixpkgs.nixlore.dev>
In-Reply-To: <464242@nixpkgs.nixlore.dev>
References: <464242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464242#issuecomment-3568026635
X-GitHub-Login: taranarmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 464242 -p julia_112-bin`
Commit: [`ed551c485a4f12fb74275095153747de3548d31e`](https://github.com/NixOS/nixpkgs/commit/ed551c485a4f12fb74275095153747de3548d31e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ed551c485a4f12fb74275095153747de3548d31e..pull/464242/head))
Merge: [`c597d56eef71f78ae76cfeb2b4e0d1ae0d4acecf`](https://github.com/NixOS/nixpkgs/commit/c597d56eef71f78ae76cfeb2b4e0d1ae0d4acecf)

Logs: https://github.com/taranarmo/nixpkgs-review-gha/actions/runs/19610719218

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- julia_112-bin

---
### `aarch64-linux`

  :x: 1 package failed to build:

- julia_112-bin

---

Error logs: `aarch64-linux`

julia_112-bin
<pre>  Closest candidates are:
    +(::Any, ::Any, !Matched::Any, !Matched::Any...)
     @ Base operators.jl:642
    +(!Matched::Main.Test33Main_atomics.Int24, ::Int64)
     @ Main.Test33Main_atomics /nix/store/ig52wadhrzxpb1p4z26wcj9s1d3q65qv-julia-bin-1.12.2/share/julia/test/atomics.jl:106
    +(!Matched::Complex{Bool}, ::Real)
     @ Base complex.jl:323
    ...

  Stacktrace:
   [1] top-level scope
     @ /nix/store/ig52wadhrzxpb1p4z26wcj9s1d3q65qv-julia-bin-1.12.2/share/julia/stdlib/v1.12/Profile/test/runtests.jl:204
   [2] macro expansion
     @ /nix/store/ig52wadhrzxpb1p4z26wcj9s1d3q65qv-julia-bin-1.12.2/share/julia/stdlib/v1.12/Test/src/Test.jl:1776 [inlined]
   [3] macro expansion
     @ /nix/store/ig52wadhrzxpb1p4z26wcj9s1d3q65qv-julia-bin-1.12.2/share/julia/stdlib/v1.12/Profile/test/runtests.jl:218 [inlined]
   [4] macro expansion
     @ /nix/store/ig52wadhrzxpb1p4z26wcj9s1d3q65qv-julia-bin-1.12.2/share/julia/stdlib/v1.12/Test/src/Test.jl:677 [inlined]
ERROR: LoadError: Test run finished with errors
in expression starting at /nix/store/ig52wadhrzxpb1p4z26wcj9s1d3q65qv-julia-bin-1.12.2/share/julia/test/runtests.jl:92</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- julia_112-bin

---

Error logs: `x86_64-darwin`

julia_112-bin
<pre>    @ /nix/store/qnj6qszq5gaszj818imaz5vzv79jjlla-julia-bin-1.12.2/share/julia/stdlib/v1.12/Distributed/src/cluster.jl:448 [inlined]
  [7] #addprocs#197
    @ /nix/store/qnj6qszq5gaszj818imaz5vzv79jjlla-julia-bin-1.12.2/share/julia/stdlib/v1.12/Distributed/src/managers.jl:472 [inlined]
  [8] addprocs_with_testenv(X::Int64; rr_allowed::Bool, kwargs::@Kwargs{})
    @ Main /nix/store/qnj6qszq5gaszj818imaz5vzv79jjlla-julia-bin-1.12.2/share/julia/test/testenv.jl:46
  [9] addprocs_with_testenv(X::Int64)
    @ Main /nix/store/qnj6qszq5gaszj818imaz5vzv79jjlla-julia-bin-1.12.2/share/julia/test/testenv.jl:40
 [10] (::var&quot;#33#34&quot;)()
    @ Main /nix/store/qnj6qszq5gaszj818imaz5vzv79jjlla-julia-bin-1.12.2/share/julia/test/runtests.jl:110
 [11] cd(f::var&quot;#33#34&quot;, dir::String)
    @ Base.Filesystem ./file.jl:112
 [12] top-level scope
    @ /nix/store/qnj6qszq5gaszj818imaz5vzv79jjlla-julia-bin-1.12.2/share/julia/test/runtests.jl:92
 [13] include(mod::Module, _path::String)
    @ Base ./Base.jl:306
 [14] exec_options(opts::Base.JLOptions)
    @ Base ./client.jl:317
 [15] _start()
    @ Base ./client.jl:550
in expression starting at /nix/store/qnj6qszq5gaszj818imaz5vzv79jjlla-julia-bin-1.12.2/share/julia/test/runtests.jl:92</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- julia_112-bin

---

Error logs: `aarch64-darwin`

julia_112-bin
<pre>    @ /nix/store/3l8xiabgrljhll5lwqxmx96qz7w3fm6y-julia-bin-1.12.2/share/julia/stdlib/v1.12/Distributed/src/cluster.jl:448 [inlined]
  [7] #addprocs#197
    @ /nix/store/3l8xiabgrljhll5lwqxmx96qz7w3fm6y-julia-bin-1.12.2/share/julia/stdlib/v1.12/Distributed/src/managers.jl:472 [inlined]
  [8] addprocs_with_testenv(X::Int64; rr_allowed::Bool, kwargs::@Kwargs{})
    @ Main /nix/store/3l8xiabgrljhll5lwqxmx96qz7w3fm6y-julia-bin-1.12.2/share/julia/test/testenv.jl:46
  [9] addprocs_with_testenv(X::Int64)
    @ Main /nix/store/3l8xiabgrljhll5lwqxmx96qz7w3fm6y-julia-bin-1.12.2/share/julia/test/testenv.jl:40
 [10] (::var&quot;#33#34&quot;)()
    @ Main /nix/store/3l8xiabgrljhll5lwqxmx96qz7w3fm6y-julia-bin-1.12.2/share/julia/test/runtests.jl:110
 [11] cd(f::var&quot;#33#34&quot;, dir::String)
    @ Base.Filesystem ./file.jl:112
 [12] top-level scope
    @ /nix/store/3l8xiabgrljhll5lwqxmx96qz7w3fm6y-julia-bin-1.12.2/share/julia/test/runtests.jl:92
 [13] include(mod::Module, _path::String)
    @ Base ./Base.jl:306
 [14] exec_options(opts::Base.JLOptions)
    @ Base ./client.jl:317
 [15] _start()
    @ Base ./client.jl:550
in expression starting at /nix/store/3l8xiabgrljhll5lwqxmx96qz7w3fm6y-julia-bin-1.12.2/share/julia/test/runtests.jl:92</pre>
