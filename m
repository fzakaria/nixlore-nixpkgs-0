From: "evanlhatch" <evanlhatch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] otel-ebpf-profiler: init at 0.0.202606
Date: Tue, 17 Feb 2026 23:48:22 +0000
Message-ID: <491551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491551
X-GitHub-Login: evanlhatch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# Description of changes

This PR adds `otel-ebpf-profiler`, the official OpenTelemetry continuous profiling tool using eBPF.

## About

otel-ebpf-profiler is a CNCF/OpenTelemetry project that provides continuous profiling for applications using eBPF, with zero code changes required.

## Things done

- [x] Built on platform(s)
  - [x] x86_64-linux
- [x] Tested using sandboxing
- [x] Tested basic functionality
- [x] Fits CONTRIBUTING.md
- [x] Package name follows naming conventions
- [x] Added myself as maintainer
- [x] Formatted with `nix fmt`

## Package Information

- **Version**: 0.0.202606
- **License**: Apache-2.0
- **Platform**: Linux only (eBPF)
- **Type**: Go + eBPF
- **Homepage**: https://github.com/open-telemetry/opentelemetry-ebpf-profiler
- **Upstream**: Official OpenTelemetry/CNCF project

## Build verification

```bash
$ nix-build -A otel-ebpf-profiler
/nix/store/...-otel-ebpf-profiler-0.0.202606

$ ./result/bin/ebpf-profiler --version
# Works as expected
```

## Additional notes

- Official OpenTelemetry project (CNCF)
- Requires Linux kernel with eBPF support
- Complementary to beyla (PR #491544) - both are eBPF observability tools

---
GitHub: https://github.com/NixOS/nixpkgs/pull/491551
base-commit: 4648a9ff341acaa6cca58a3547b29574543a76d7
