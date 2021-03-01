From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: minecraft: game doesn't launch after #114134
Date: Mon, 01 Mar 2021 08:21:56 +0000
Message-ID: <114732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114732
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
When launching the actual game from the packaged launcher the launcher closes as usual but the game never starts.

**To Reproduce**
Steps to reproduce the behavior:
1. Get the latest Minecraft package from unstable.
2. Sign into your account.
3. Try playing the latest release of the game, 1.16.5.

**Expected behavior**
I expected the game to launch.

**Additional context**
As the title says, this didn't happen before #114134 and is fixed when overriding those changes.

**Notify maintainers**
@cpages @ryantm @infinisil

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.99, NixOS, 21.05pre272380.f6b5bfdb470 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(root): `"nixos-21.05pre272380.f6b5bfdb470"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: minecraft
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/114732
