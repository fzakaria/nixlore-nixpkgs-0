From: "erics118" <52634785+erics118@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.hadolint: add back justStaticExecutables and fix Paths_ references on aarch64-darwin
Date: Sun, 31 May 2026 02:47:20 +0000
Message-ID: <526202.patch.f5ac22aba5c4@nixpkgs.nixlore.dev>
In-Reply-To: <526202@nixpkgs.nixlore.dev>
References: <526202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526202/commits/f5ac22aba5c4451a79004e94ebf0c574c9833caf
X-GitHub-Login: erics118
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

closure goes from 4.3 Gib to 127.8 Mib

removes outdated `disableCabalFlag "static"`, as such a flag is no longer defined
---
[nixlore: this commit changes 52691 files, too many to show as a patch.]

The whole patch: https://github.com/NixOS/nixpkgs/commit/f5ac22aba5c4451a79004e94ebf0c574c9833caf.patch
