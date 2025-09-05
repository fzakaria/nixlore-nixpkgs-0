From: "timholl" <timholl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/lxd: fails to start VMs
Date: Fri, 05 Sep 2025 10:27:06 +0000
Message-ID: <440382.c3257867049@nixpkgs.nixlore.dev>
In-Reply-To: <440382@nixpkgs.nixlore.dev>
References: <440382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/440382#issuecomment-3257867049
X-GitHub-Login: timholl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In my limited understanding, possible options may be

- Pin the QEMU version to the one that the LTS version is intended for and tested against (conceptually the best option?).
- Ask the LXD maintainers to include [the fix](https://github.com/canonical/lxd/issues/15771) into their LTS and wait for the next release
