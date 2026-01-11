From: "Emin017" <Emin017@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yosys-slang: init at 0-unstable-2025-12-15
Date: Sun, 11 Jan 2026 12:50:05 +0000
Message-ID: <472800.rc2679514738@nixpkgs.nixlore.dev>
In-Reply-To: <472800.rc2679512082@nixpkgs.nixlore.dev>
References: <472800@nixpkgs.nixlore.dev> <472800.rc2679512082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472800#discussion_r2679514738
X-GitHub-Login: Emin017
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yo/yosys-slang/package.nix b/pkgs/by-name/yo/yosys-slang/package.nix

It looks like we’re running into some non-reproducible behavior — the hash values differ across machines in CI. https://github.com/Emin017/nixpkgs-review-gha/actions/runs/20895283307
