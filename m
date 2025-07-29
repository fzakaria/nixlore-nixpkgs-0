From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] verilator: 5.034 -> 5.038
Date: Tue, 29 Jul 2025 14:20:51 +0000
Message-ID: <429321.c3132768360@nixpkgs.nixlore.dev>
In-Reply-To: <429321@nixpkgs.nixlore.dev>
References: <429321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429321#issuecomment-3132768360
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 429321`

Logs: https://github.com/acid-bong/nixpkgs-review-gha/actions/runs/16597609432

---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- fusesoc
- fusesoc.dist
- hal-hardware-analyzer
- veridian
- verilator

---
### `aarch64-linux`

  :white_check_mark: 5 packages built:

- fusesoc
- fusesoc.dist
- hal-hardware-analyzer
- veridian
- verilator

---
### `x86_64-darwin` (sandbox = true)

  :x: 4 packages failed to build:

- fusesoc
- fusesoc.dist
- hal-hardware-analyzer
- verilator

---

Error logs: `x86_64-darwin`

verilator
<pre>        SystemC 3.0.1-Accellera --- Jan  1 1980 00:00:00
        Copyright (c) 1996-2024 by all Contributors,
        ALL RIGHTS RESERVED
[0] Model running...

Enabling waves into logs/vlt_dump.vcd...
[43000] fastclk is 5 times faster than clk

*-* All Finished *-*
- sub.v:45: Verilog $finish

-- COVERAGE ----------------
/nix/build/nix-build-verilator-5.038.drv-4332-3868352850/source/bin/verilator_coverage --annotate logs/annotated logs/coverage.dat
Total coverage (8/36) 22.00%
See lines with '%00' in logs/annotated

-- DONE --------------------
To see waveforms, open vlt_dump.vcd in a waveform viewer

make[1]: Leaving directory '/nix/build/nix-build-verilator-5.038.drv-4332-3868352850/source/examples/make_tracing_sc'</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 4 packages failed to build:

- fusesoc
- fusesoc.dist
- hal-hardware-analyzer
- verilator

---

Error logs: `aarch64-darwin`

verilator
<pre>        SystemC 3.0.1-Accellera --- Jan  1 1980 00:00:00
        Copyright (c) 1996-2024 by all Contributors,
        ALL RIGHTS RESERVED
[0] Model running...

Enabling waves into logs/vlt_dump.vcd...
[43000] fastclk is 5 times faster than clk

*-* All Finished *-*
- sub.v:45: Verilog $finish

-- COVERAGE ----------------
/nix/build/nix-build-verilator-5.038.drv-3334-1562185630/source/bin/verilator_coverage --annotate logs/annotated logs/coverage.dat
Total coverage (8/36) 22.00%
See lines with '%00' in logs/annotated

-- DONE --------------------
To see waveforms, open vlt_dump.vcd in a waveform viewer

make[1]: Leaving directory '/nix/build/nix-build-verilator-5.038.drv-3334-1562185630/source/examples/make_tracing_sc'</pre>
