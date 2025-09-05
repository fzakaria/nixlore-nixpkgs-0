From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/lxd: fails to start VMs
Date: Fri, 05 Sep 2025 12:24:39 +0000
Message-ID: <440382.c3258170361@nixpkgs.nixlore.dev>
In-Reply-To: <440382@nixpkgs.nixlore.dev>
References: <440382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/440382#issuecomment-3258170361
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’d recommend a third option instead, which is use Incus. 
The Incus project strives for multi distro support, so frequently merges patches for things like new qemu fixes even for LTS. 

Trying to downgrade qemu may be non-trivial and could expose users to security issues if any occur in the older qemu.
