From: "bkaney" <bkaney@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] rh: init at 0.2.1
Date: Wed, 17 Jun 2026 03:36:58 +0000
Message-ID: <532525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532525
X-GitHub-Login: bkaney
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

Add `rh` (Rust Health), a high-performance FHIR toolkit and CLI written in Rust.

## Package Info
- **Homepage**: https://github.com/reason-healthcare/rh
- **Crates.io**: https://crates.io/crates/rh-cli
- **License**: MIT OR Apache-2.0
- **MSRV**: Rust 1.91+

## Details

Rust Health (rh) is a modern, high-performance toolkit for working with HL7® FHIR®, purpose-built in Rust. Ships as a cross-platform CLI, Rust library crates, and WebAssembly-backed npm packages.

### Features
- **FHIR resource validation** — Validate FHIR resources against specifications
- **FHIRPath evaluation** — Query FHIR resources using FHIRPath expressions
- **FHIR Shorthand (FSH)** — Compile FSH source files to FHIR JSON profiles
- **CQL support** — Translate Clinical Quality Language to ELM format
- **FHIR package management** — Download and manage FHIR packages
- **VCL support** — Value Set Composition Language expressions

### Build Notes
- This package builds the rh-cli crate from a Cargo workspace monorepo
- Only the CLI binary is included; Rust library crates are separate
- WebAssembly packages are npm packages (separate PR)

### Testing
The package was tested locally with verification of hashes against the GitHub repository.

## Checklist
- [x] Package builds successfully
- [x] Binary executes and outputs expected help
- [x] Hashes verified against GitHub releases
- [x] License field correct
- [x] Meta fields populated

---
GitHub: https://github.com/NixOS/nixpkgs/pull/532525
base-commit: 14410cc1ff88addca5063a1410f2af69ea705bf6
