From: "ushitora-anqou" <ushitora-anqou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] minikube: set libvirt to LD_LIBRARY_PATH to avoid 'Failed to open libvirt.so.0' error
Date: Sat, 30 May 2026 15:14:10 +0000
Message-ID: <515059.c4583220731@nixpkgs.nixlore.dev>
In-Reply-To: <515059@nixpkgs.nixlore.dev>
References: <515059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515059#issuecomment-4583220731
X-GitHub-Login: ushitora-anqou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@paul-snively If you'd like to use this patch before it's merged, you can download and use the patched [`minikube.nix`](https://github.com/ushitora-anqou/nixpkgs/blob/40bc259b6d9a88eb2681195def7061b4fb912d9a/pkgs/by-name/mi/minikube/package.nix) on your own like this (and, actually, this is what I'm doing right now):

```nix
environment.systemPackages = [(pkgs.callPackage ./minikube.nix {})];
```
