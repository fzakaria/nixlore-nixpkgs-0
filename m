From: "spiage" <spiage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-test-driver: Make a library
Date: Thu, 30 Apr 2026 16:16:53 +0000
Message-ID: <515095.c4354167167@nixpkgs.nixlore.dev>
In-Reply-To: <515095@nixpkgs.nixlore.dev>
References: <515095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515095#issuecomment-4354167167
X-GitHub-Login: spiage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pkpbynum right now nix is broken on the master branch, and I thought your PR would fix it. =)
```
I have a temporary workaround 
  nixpkgs.overlays = [
    (final: prev: {
      nix = prev.nix.overrideAttrs (_: {
        doCheck = false;
      });
    })
  ]; 
```
 
Do I need to open a new issue?
