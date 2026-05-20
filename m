From: "ShalokShalom" <ShalokShalom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Replace mosh with mosh-go
Date: Wed, 20 May 2026 14:03:58 +0000
Message-ID: <522248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/522248
X-GitHub-Login: ShalokShalom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Considering the main (old) implementation [has not had a release in many years](https://github.com/mobile-shell/mosh/releases) and only a handfull of commits since then, its maybe a good idea to switch to this new, fresh go implementation:

https://github.com/unixshells/mosh-go

Its also C vs Go, so a win on all fronts. 

@skeuchel

---
GitHub: https://github.com/NixOS/nixpkgs/issues/522248
