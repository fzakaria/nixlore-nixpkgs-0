From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?PKCS7_CBC_Padding_Oracle_=E2=80=94_Plaintext_Recovery?=
Date: Sat, 11 Apr 2026 08:40:54 +0000
Message-ID: <508871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/508871
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-5504](https://nvd.nist.gov/vuln/detail/CVE-2026-5504)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-1042)
- affected package maintainers: cc @vifino, @fabaff

## Description

A padding oracle exists in wolfSSL's PKCS7 CBC decryption that could allow an attacker to recover plaintext through repeated decryption queries with modified ciphertext. In previous versions of wolfSSL the interior padding bytes are not validated.

## References

- https://github.com/wolfSSL/wolfssl/pull/10088

Affected packages
- `wolfssl` (5.9.0@nixos-25.11, 5.9.0@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/508871
