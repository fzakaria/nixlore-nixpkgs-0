From: "raj-magesh" <raj-magesh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildEnv: cannot build any two haskellPackages
Date: Mon, 16 Mar 2026 20:16:43 +0000
Message-ID: <498023.c4070342084@nixpkgs.nixlore.dev>
In-Reply-To: <498023@nixpkgs.nixlore.dev>
References: <498023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/498023#issuecomment-4070342084
X-GitHub-Login: raj-magesh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The same issue happens when I try to install multiple packages from the `pkgs.tree-sitter-grammars` namespace:

```
error: builder for '/nix/store/xn194i902h8psqnnxccwk315fwqm2ymb-home-manager-path.drv' failed with exit code 25;
       last 5 log lines:
       > pkgs.buildEnv error: two given paths contain a conflicting subpath:
       >   `/nix/store/in6ak9rdp40wxjr1iclww4hkph5w0hdq-tree-sitter-bash-0.25.1/parser' and
       >   `/nix/store/2xavjvmngayfswfhk23xvwafwxkifnb4-tree-sitter-awk-0.7.2/parser'
       > hint: this may be caused by two different versions of the same package in buildEnv's `paths` parameter
       > hint: `pkgs.nix-diff` can be used to compare derivations
       For full logs, run:
        nix log /nix/store/xn194i902h8psqnnxccwk315fwqm2ymb-home-manager-path.drv
```
