From: "gabyx" <gabyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] docs: gitlab-runner with example & VM test (shell-runner & podman-runner)
Date: Sun, 16 Nov 2025 20:53:48 +0000
Message-ID: <441161.c3539344211@nixpkgs.nixlore.dev>
In-Reply-To: <441161@nixpkgs.nixlore.dev>
References: <441161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441161#issuecomment-3539344211
X-GitHub-Login: gabyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Nebucatnetzer: thanks introducing me to nixos VM tests, we have now a first draft of a working gitlab-runner vmTest.
I will in the next continuation add some different runners to the VM test from

-  simple one (just shell executor) for testing that gitlab-runner registers and works.
-  the more complex example with all bells and whistles, nix-daemon in *container* and mounted into job containers.
