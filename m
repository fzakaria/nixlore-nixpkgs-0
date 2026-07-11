From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] antigravity: rename to antigravity-ide; 1.23.2 -> 2.1.1
Date: Sat, 11 Jul 2026 05:53:44 +0000
Message-ID: <522168.r4676720283@nixpkgs.nixlore.dev>
In-Reply-To: <522168@nixpkgs.nixlore.dev>
References: <522168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522168#pullrequestreview-4676720283
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
❯  nix run github:nixos/nixpkgs/refs/pull/522168/merge#antigravity-ide --impure 
error:
       … while calling a functor (an attribute set with a '__functor' attribute)
         at «github:nixos/nixpkgs/d0395ff»/lib/customisation.nix:322:7:
          321|     if unpassedArgs == { } || all (value: value) (attrValues unpassedArgs) then
          322|       makeOverridable f allArgs
             |       ^
          323|     else

       … while evaluating a branch condition
         at «github:nixos/nixpkgs/d0395ff»/lib/customisation.nix:174:9:
          173|         in
          174|         if isAttrs result then
             |         ^
          175|           result

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: attribute 'strictDeps' already defined at «github:nixos/nixpkgs/d0395ff»/pkgs/applications/editors/vscode/generic.nix:184:5
       at «github:nixos/nixpkgs/d0395ff»/pkgs/applications/editors/vscode/generic.nix:262:5:
          261|
          262|     strictDeps = true;
             |     ^
          263|     __structuredAttrs = true;
```
