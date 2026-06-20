From: "paul-snively" <paul-snively@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] minikube: set libvirt to LD_LIBRARY_PATH to avoid 'Failed to open libvirt.so.0' error
Date: Sat, 20 Jun 2026 18:13:12 +0000
Message-ID: <515059.c4759483427@nixpkgs.nixlore.dev>
In-Reply-To: <515059@nixpkgs.nixlore.dev>
References: <515059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515059#issuecomment-4759483427
X-GitHub-Login: paul-snively
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @paul-snively If you'd like to use this patch before it's merged, you can download and use the patched [`minikube.nix`](https://github.com/ushitora-anqou/nixpkgs/blob/40bc259b6d9a88eb2681195def7061b4fb912d9a/pkgs/by-name/mi/minikube/package.nix) on your own like this (and, actually, this is what I'm doing right now):
> 
> ```nix
> environment.systemPackages = [(pkgs.callPackage ./minikube.nix {})];
> ```

Thanks! My problem is I'm writing a book using flox (hence nix) and Minikube, so this really needs to work out-of-the-box, which means I have to wait. :smile:
