From: "ambiso" <ambiso@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libvirt: fix virt-secret-init-encryption
Date: Sun, 08 Mar 2026 12:36:11 +0000
Message-ID: <496839.c4018976808@nixpkgs.nixlore.dev>
In-Reply-To: <496839@nixpkgs.nixlore.dev>
References: <496839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496839#issuecomment-4018976808
X-GitHub-Login: ambiso
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How to get these changes into a NixOS installation today?

If you're using flakes I think you should be able to add a `/master` to your nixpkgs url - e.g.:

```nix
{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/master";
# ...
```

Then run `nix flake update` and `nixos-rebuild switch`.

If you only want to update libvirt it might be a little more involved.

If you're not using flakes I think you need to modify your channel.
