From: "taranarmo" <taranarmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] julia_112-bin: 1.12.3 -> 1.12.4
Date: Thu, 08 Jan 2026 12:35:12 +0000
Message-ID: <478023.c3723678354@nixpkgs.nixlore.dev>
In-Reply-To: <478023@nixpkgs.nixlore.dev>
References: <478023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478023#issuecomment-3723678354
X-GitHub-Login: taranarmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 478023`
Commit: [`88180d4a18801611980a0c806c22b94a5d453a50`](https://github.com/NixOS/nixpkgs/commit/88180d4a18801611980a0c806c22b94a5d453a50) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/88180d4a18801611980a0c806c22b94a5d453a50..pull/478023/head))
Merge: [`7a4b1d01cdd294810b0877d3e3b77137e4f22fa4`](https://github.com/NixOS/nixpkgs/commit/7a4b1d01cdd294810b0877d3e3b77137e4f22fa4)

Logs: https://github.com/taranarmo/nixpkgs-review-gha/actions/runs/20813850048

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- julia-bin (julia-stable-bin, julia_112-bin)

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- julia-bin (julia-stable-bin, julia_112-bin)

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- julia-bin (julia-stable-bin, julia_112-bin)

---

Error logs: `x86_64-darwin`

julia-bin
<pre>    @ /nix/store/z7f39kp8fy4jg9wcpabpgawl3j7z9nks-julia-bin-1.12.4/share/julia/stdlib/v1.12/Distributed/src/cluster.jl:448 [inlined]
  [7] #addprocs#197
    @ /nix/store/z7f39kp8fy4jg9wcpabpgawl3j7z9nks-julia-bin-1.12.4/share/julia/stdlib/v1.12/Distributed/src/managers.jl:472 [inlined]
  [8] addprocs_with_testenv(X::Int64; rr_allowed::Bool, kwargs::@Kwargs{})
    @ Main /nix/store/z7f39kp8fy4jg9wcpabpgawl3j7z9nks-julia-bin-1.12.4/share/julia/test/testenv.jl:46
  [9] addprocs_with_testenv(X::Int64)
    @ Main /nix/store/z7f39kp8fy4jg9wcpabpgawl3j7z9nks-julia-bin-1.12.4/share/julia/test/testenv.jl:40
 [10] (::var&quot;#33#34&quot;)()
    @ Main /nix/store/z7f39kp8fy4jg9wcpabpgawl3j7z9nks-julia-bin-1.12.4/share/julia/test/runtests.jl:113
 [11] cd(f::var&quot;#33#34&quot;, dir::String)
    @ Base.Filesystem ./file.jl:112
 [12] top-level scope
    @ /nix/store/z7f39kp8fy4jg9wcpabpgawl3j7z9nks-julia-bin-1.12.4/share/julia/test/runtests.jl:95
 [13] include(mod::Module, _path::String)
    @ Base ./Base.jl:306
 [14] exec_options(opts::Base.JLOptions)
    @ Base ./client.jl:317
 [15] _start()
    @ Base ./client.jl:550
in expression starting at /nix/store/z7f39kp8fy4jg9wcpabpgawl3j7z9nks-julia-bin-1.12.4/share/julia/test/runtests.jl:95</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- julia-bin (julia-stable-bin, julia_112-bin)

---

Error logs: `aarch64-darwin`

julia-bin
<pre>    @ /nix/store/3lv4a3ik7ir4kznlwgy9di66l8yibqs7-julia-bin-1.12.4/share/julia/stdlib/v1.12/Distributed/src/cluster.jl:448 [inlined]
  [7] #addprocs#197
    @ /nix/store/3lv4a3ik7ir4kznlwgy9di66l8yibqs7-julia-bin-1.12.4/share/julia/stdlib/v1.12/Distributed/src/managers.jl:472 [inlined]
  [8] addprocs_with_testenv(X::Int64; rr_allowed::Bool, kwargs::@Kwargs{})
    @ Main /nix/store/3lv4a3ik7ir4kznlwgy9di66l8yibqs7-julia-bin-1.12.4/share/julia/test/testenv.jl:46
  [9] addprocs_with_testenv(X::Int64)
    @ Main /nix/store/3lv4a3ik7ir4kznlwgy9di66l8yibqs7-julia-bin-1.12.4/share/julia/test/testenv.jl:40
 [10] (::var&quot;#33#34&quot;)()
    @ Main /nix/store/3lv4a3ik7ir4kznlwgy9di66l8yibqs7-julia-bin-1.12.4/share/julia/test/runtests.jl:113
 [11] cd(f::var&quot;#33#34&quot;, dir::String)
    @ Base.Filesystem ./file.jl:112
 [12] top-level scope
    @ /nix/store/3lv4a3ik7ir4kznlwgy9di66l8yibqs7-julia-bin-1.12.4/share/julia/test/runtests.jl:95
 [13] include(mod::Module, _path::String)
    @ Base ./Base.jl:306
 [14] exec_options(opts::Base.JLOptions)
    @ Base ./client.jl:317
 [15] _start()
    @ Base ./client.jl:550
in expression starting at /nix/store/3lv4a3ik7ir4kznlwgy9di66l8yibqs7-julia-bin-1.12.4/share/julia/test/runtests.jl:95</pre>
