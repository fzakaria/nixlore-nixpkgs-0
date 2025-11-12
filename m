From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Tracking: Nim Programing Language
Date: Wed, 12 Nov 2025 08:06:15 +0000
Message-ID: <460877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/460877
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This issue is to improve the situation of nim in nixpkgs.

- [x] https://github.com/NixOS/nixpkgs/pull/460881
- [x] ~~Consider if we want to keep our SBOM builder, Discussion:~~ https://github.com/NixOS/nixpkgs/issues/498870. Still want to consider keeping this builder as it's not an issue for maintenance.
- [x] https://github.com/NixOS/nixpkgs/pull/513302
- [x] https://github.com/NixOS/nixpkgs/pull/496960 (Waiting on a merge/extra reviews)
   - [x] Remove nim2 & nim1 and respective nim-*_* nim_*_*.
   - [x] Add Warning for Nim 1 Users to migrate to nim 2.
   - [x] Update nim to 2.2.10
   - [x] Warn a removal of requiredNimVersions (as we will be from now using nim and nim-unwrapped).
   - [x] Bootstrapped Compiler
- [ ] https://github.com/NixOS/nixpkgs/pull/561257
- [ ] https://github.com/NixOS/nixpkgs/issues/308593
- [ ] Active Team Members
	- There is me @daylinmorgan and @eclairevoyant ATM 
	- However I would like more people (committers/non-committers) to join the nim team.
- [x] [Matrix Channel][matrix]
	- [x] Create channel. 
	- [x] Alias to `nim:nixos.org`.
	- [x] Branding are left to do.

Previous work:
- [x] https://github.com/NixOS/nixpkgs/pull/460946

CC @NixOS/nim 

[matrix]: https://matrix.to/#/#nim:nixos.org

---
GitHub: https://github.com/NixOS/nixpkgs/issues/460877
