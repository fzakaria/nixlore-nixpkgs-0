From: "Xyz00777" <Xyz00777@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.mitogen: 0.3.31 -> 0.3.32
Date: Sun, 23 Nov 2025 00:48:16 +0000
Message-ID: <463780.c3567243059@nixpkgs.nixlore.dev>
In-Reply-To: <463780@nixpkgs.nixlore.dev>
References: <463780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463780#issuecomment-3567243059
X-GitHub-Login: Xyz00777
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

edit: sorry my fault i used python3.13-mitogen (so the name) and not the correct package whith was python313Packages.mitogen
have a greate week and thanks for updating the package ... :)

hi @fabaff am i doing something wrong?
when i try to load it with nix-shell i get the following error:
on nixos-unstable and also nixpkgs-unstable
```
error:
       … while evaluating an expression to select 'drvPath' on it
         at «internal»:1:552:
       … while evaluating strict
         at «internal»:1:552:
       (stack trace truncated; use '--show-trace' to show the full trace)

       error: attempt to call something which is not a function but a set: { type = "derivation"; CPPFLAGS = «thunk»; LDFLAGS = «thunk»; LIBS = «thunk»; NIX_LDFLAGS = «thunk»; NIX_MAIN_PROGRAM = «thunk»; PYTHONHASHSEED = «thunk»; __ignoreNulls = true; __structuredAttrs = true; all = «thunk»; «85 attributes elided» }
       at «string»:1:107:
            1| {...}@args: with import <nixpkgs> args; (pkgs.runCommandCC or pkgs.runCommand) "shell" { buildInputs = [ (python3.13-mitogen) ]; } ""
             |                                                                                                           ^
```
