From: "neutrinoceros" <neutrinoceros@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: deep_chainmap: enabling tests
Date: Sun, 10 May 2026 12:48:35 +0000
Message-ID: <518693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/518693
X-GitHub-Login: neutrinoceros
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, deep-chainmap author here.
I noticed the package wasn't tested following this comment
https://github.com/NixOS/nixpkgs/blob/9f15025aa9053aaadfdcd195d20c85a68c0900e6/pkgs/development/python-modules/deep-chainmap/default.nix#L21-L22

but tests *are* available on PyPI, at least in version 0.1.3 (which is the currently pin).
What is the procedure for enabling them to run ? I expect I'd need to turn this switch on, of course, but what else would be needed, in particular to specify test dependencies ? (all that's needed is pytest)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/518693
