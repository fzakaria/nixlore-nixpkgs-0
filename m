From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/sshd: support match blocks in `settings`
Date: Sat, 10 Oct 2026 01:40:16 +0000
Message-ID: <572312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/572312
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

E.g.
```
Match User forgejo
  AcceptEnv GIT_PROTOCOL
```
as suggested for the Forgejo module in https://github.com/NixOS/nixpkgs/pull/572311.
I would like to be able to set something like
```nix
services.openssh."Match User forgejo" = {
  AcceptEnv = [ "GIT_PROTOCOL" ];
};
```
but I'm open to other suggestions for what the interface should look like.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/572312
