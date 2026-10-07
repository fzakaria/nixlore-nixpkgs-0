From: "tomalexander" <tomalexander@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: minimal iso doesn't appear to work in bhyve
Date: Wed, 07 Oct 2026 17:28:09 +0000
Message-ID: <569320.c6043196464@nixpkgs.nixlore.dev>
In-Reply-To: <569320@nixpkgs.nixlore.dev>
References: <569320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/569320#issuecomment-6043196464
X-GitHub-Login: tomalexander
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well I took the [current minimal ISO](https://releases.nixos.org/nixos/26.05/nixos-26.05.11527.2efa67fd26b6/nixos-minimal-26.05.11527.2efa67fd26b6-x86_64-linux.iso) ([sha256](https://releases.nixos.org/nixos/26.05/nixos-26.05.11527.2efa67fd26b6/nixos-minimal-26.05.11527.2efa67fd26b6-x86_64-linux.iso.sha256) `fe3a4dba39913eb38f30fdb1f52dfc4b9d1fc837f5e5fbef42a9c9fa593bcc48`) and burned it to a DVD+RW and successfully booted it on my laptop. Then I took that same ISO and attempted to boot it as a CD in bhyve, which ran into the issue you described.

So it at least works on physical hardware. The bug could still be in either bhyve or nixpkgs, but FWIW it works on real physical hardware with real DVDs.
