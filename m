From: "evanlhatch" <evanlhatch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] greptimedb, octelium, openspec, otel-ebpf-profiler: init at various versions
Date: Tue, 17 Feb 2026 23:45:11 +0000
Message-ID: <491548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491548
X-GitHub-Login: evanlhatch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# Description of changes

This PR adds four observability and infrastructure tools:

1. **greptimedb** - Cloud-native unified observability database for metrics, logs and traces
2. **octelium** - Self-hosted unified zero trust secure access platform
3. **openspec** - AI-native system for spec-driven development
4. **otel-ebpf-profiler** - Continuous profiling for OpenTelemetry using eBPF

All packages build successfully and have been tested locally.

## Things done

- [x] Built on platform(s)
  - [x] x86_64-linux
- [x] Tested using sandboxing
- [x] Tested basic functionality of all binary files
- [x] Fits CONTRIBUTING.md
- [x] Package names follow naming conventions
- [x] Added myself as maintainer
- [x] Formatted with `nix fmt`

## Package Details

### greptimedb
- **Version**: 1.0.0-rc.1
- **License**: Apache-2.0
- **Platform**: Linux (x86_64)
- **Type**: Pre-built binary
- **Homepage**: https://greptime.com

### octelium
- **Version**: 0.27.0
- **License**: Apache-2.0 (client), AGPL-3.0 (cluster components, not included)
- **Platform**: Unix (Linux + macOS)
- **Type**: Go
- **Homepage**: https://github.com/octelium/octelium
- **Note**: Builds 3 CLI tools: octelium, octeliumctl, octops

### openspec
- **Version**: 1.1.1
- **License**: MIT
- **Platform**: All
- **Type**: Node.js + pnpm
- **Homepage**: https://github.com/Fission-AI/OpenSpec
- **Note**: Spec-driven development framework for AI coding assistants (24.4k+ stars)

### otel-ebpf-profiler
- **Version**: 0.0.202606
- **License**: Apache-2.0
- **Platform**: Linux only
- **Type**: Go + eBPF
- **Homepage**: https://github.com/open-telemetry/opentelemetry-ebpf-profiler
- **Note**: Official OpenTelemetry/CNCF project

## Build verification

All packages built successfully:

```bash
$ nix-build -A greptimedb
/nix/store/...-greptimedb-1.0.0-rc.1

$ nix-build -A octelium
/nix/store/...-octelium-0.27.0

$ nix-build -A openspec
/nix/store/...-openspec-1.1.1

$ nix-build -A otel-ebpf-profiler
/nix/store/...-otel-ebpf-profiler-0.0.202606
```

## Additional notes

- All packages have been formatted with `nix fmt`
- greptimedb uses pre-built binary (faster, but Linux x86_64 only)
- otel-ebpf-profiler and beyla (PR #491544) are complementary eBPF observability tools
- openspec is a popular tool (24.4k stars) for AI-assisted development

---
GitHub: https://github.com/NixOS/nixpkgs/pull/491548
base-commit: 5b5deccdf8175fa614afbcf2ce79b4a906b40105
