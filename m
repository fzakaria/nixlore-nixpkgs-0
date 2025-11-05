From: "pharra" <pharra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/stage-1: failed to boot system with zfs root
Date: Wed, 05 Nov 2025 12:30:06 +0000
Message-ID: <457782.c3490956880@nixpkgs.nixlore.dev>
In-Reply-To: <457782@nixpkgs.nixlore.dev>
References: <457782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/457782#issuecomment-3490956880
X-GitHub-Login: pharra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I had the same issue and compared to a system set up with disko.
> 
> Adding `options = [ "zfsutil" ];` to the `fileSystems` entry with `fsType = "zfs"` fixes it for me without setting any mountpoint to legacy.

it works for me
