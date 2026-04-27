From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Ollama Tensor Model Transfer transfer.go digestToPath path traversal
Date: Mon, 27 Apr 2026 08:39:12 +0000
Message-ID: <513933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/513933
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-7020](https://nvd.nist.gov/vuln/detail/CVE-2026-7020)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-1278)
- affected package maintainers: cc @dit7ya, @prusnak, @abysssol

## Description

A security flaw has been discovered in Ollama up to 0.20.2. This affects the function digestToPath of the file x/imagegen/transfer/transfer.go of the component Tensor Model Transfer Handler. The manipulation of the argument digest results in path traversal. The attack may be performed from remote. This attack is characterized by high complexity. The exploitability is reported as difficult. The exploit has been released to the public and may be used for attacks. The vendor was contacted early about this disclosure but did not respond in any way.

**5.6 MEDIUM** | CVSS:3.1/AV:N/AC:H/PR:N/UI:N/S:U/C:L/I:L/A:L/E:P/RL:X/RC:R
- CVSS version: 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): Low (L)
- Integrity (I): Low (L)
- Availability (A): Low (L)
- Exploit Code Maturity (E): Proof-of-Concept (P)
- Remediation Level (RL): Not Defined (X)
- Report Confidence (RC): Reasonable (R)

Affected packages
- `ollama` (0.12.11@nixos-25.11, 0.21.0@nixos-unstable)
- `ollama-cpu` (0.12.11@nixos-25.11, 0.21.0@nixos-unstable)
- `ollama-cuda` (0.12.11@nixos-25.11, 0.21.0@nixos-unstable)
- `ollama-rocm` (0.12.11@nixos-25.11, 0.21.0@nixos-unstable)
- `ollama-vulkan` (0.12.11@nixos-25.11, 0.21.0@nixos-unstable)
- `pkgsRocm.ollama` (0.12.11@nixos-25.11, 0.21.0@nixos-unstable)

## Additional comment
```
PoC: https://github.com/davidrxchester/CVE-2026-7020
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/513933
