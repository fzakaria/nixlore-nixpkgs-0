From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] docs: gitlab-runner with example & VM test (shell-runner & podman-runner)
Date: Fri, 19 Dec 2025 15:53:26 +0000
Message-ID: <441161.c3675573168@nixpkgs.nixlore.dev>
In-Reply-To: <441161@nixpkgs.nixlore.dev>
References: <441161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441161#issuecomment-3675573168
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This merge broke `nixosTests.gitlab` eval and it's now blocking the `nixos-unstable` channel.  Simple test:
```bash
$ nix eval -f. nixosTests.gitlab.drvPath
error: attribute 'drvPath' in selection path 'nixosTests.gitlab.drvPath' not found
```
