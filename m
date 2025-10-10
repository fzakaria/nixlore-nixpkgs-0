From: "DemiMarie" <DemiMarie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `nix-shell` produces errors like `0=SOMETHING: invalid identifier`
Date: Fri, 10 Oct 2025 23:59:47 +0000
Message-ID: <450847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/450847
X-GitHub-Login: DemiMarie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When running under Konsole, I somethings get errors like `bash: 0=something: invalid identifier` from `nix-shell`, causing the shell to not start.  I think the “something” is usually `a` but don’t remember exactly.

I believe the problem is always reproducible for a given package unless nixpkgs is upgraded.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/450847
