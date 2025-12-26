From: "Mag1cByt3s" <Mag1cByt3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] netexec: 1.4.0 -> 1.5.0
Date: Fri, 26 Dec 2025 07:04:12 +0000
Message-ID: <474254.c3692303260@nixpkgs.nixlore.dev>
In-Reply-To: <474254@nixpkgs.nixlore.dev>
References: <474254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474254#issuecomment-3692303260
X-GitHub-Login: Mag1cByt3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated netexec 1.5.0 hash and adjusted python deps:
  - add certipy-ad and pefile
  - drop bloodhound-ce from runtime checks (no python package in nixpkgs)
  Tests: nix-build -A netexec
