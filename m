From: "naturallaw777" <naturallaw777@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] btcpayserver: 2.3.4 -> 2.4.2
Date: Thu, 06 Aug 2026 06:10:05 +0000
Message-ID: <549757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549757
X-GitHub-Login: naturallaw777
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary

Bumps `btcpayserver` from 2.3.4 to 2.4.2 (latest upstream release).

BTCPay Server 2.4.2 contains a **fix for a critical security vulnerability** (TOTP bypass via Greenfield Basic authentication).
It also continues the migration to .NET 10 started in 2.4.0.

Release notes:
- https://github.com/btcpayserver/btcpayserver/releases/tag/v2.4.2 (Critical security fix)
- https://github.com/btcpayserver/btcpayserver/releases/tag/v2.4.1
- https://github.com/btcpayserver/btcpayserver/releases/tag/v2.4.0
- https://blog.btcpayserver.org/migrating-to-net10/

## Things done

- [x] Updated `package.nix` to 2.4.2
- [x] Manually updated `deps.json` to include new versions of `NBitcoin`, `NBXplorer.Client`, `HtmlSanitizer`, and `NBitcoin.Altcoins`
- [x] Followed the [contribution guidelines](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md)

I used AI to build this for me.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/549757
base-commit: eb35384a72faa3e97c0099f1a0346f27274633ea
