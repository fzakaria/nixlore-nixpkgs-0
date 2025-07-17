From: "Verity-Freedom" <Verity-Freedom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Portable dependencies?
Date: Thu, 17 Jul 2025 02:31:54 +0000
Message-ID: <425977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425977
X-GitHub-Login: Verity-Freedom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let's say I want a global version of a program that works on all Linux distributions.

I check its dependencies using ldd, collect 9 dependencies, put them in the program's folder, and suggest running the program using a .sh script that contains the line LD_LIBRARY_PATH=. In this form, the program has proven to be functional on arch linux: before adding the dependencies and this line to the sh script, the program did not run correctly (it crashed).

However, NixOS says: NixOS cannot run dynamically linked executables intended for generic linux environments out of the box.

I wanted to use fully portable dependencies so that I didn't have to mess with any system, and this approach works well on other distributions (and was actually recommended by chatgpt), but it doesn't work on NixOs. Using portable dependencies is highly deterministic and allows you to run the program identically on different distributions that don't have the necessary dependencies. I don't see any reason why this shouldn't be allowed on NixOs. But I don't use NixOs: I'm annoyed that my program doesn't work on NixOs the way I wanted it to work on it.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/425977
