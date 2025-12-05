From: "Jayman2000" <Jayman2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: writers.{writePyPy3,writePyPy3Bin,writePython3,writePython3Bin}: Support type checking
Date: Fri, 05 Dec 2025 12:44:35 +0000
Message-ID: <468086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/468086
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When you create a Python script using `pkgs.writers.writePyPy3`, `pkgs.writers.writePyPy3Bin`, `pkgs.writers.writePython3` or `pkgs.writers.writePython3Bin`, [the script will be linted using Flake8](https://github.com/NixOS/nixpkgs/blob/0b98eaa8036ea3e071bcdbcd1416612cd859571e/pkgs/build-support/writers/scripts.nix#L1154-L1157). It would be nice if there was an option to type check the script using [mypy](https://www.mypy-lang.org).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/468086
