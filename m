From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [25.11] linux_7_0: init at 7.0
Date: Fri, 17 Apr 2026 12:02:50 +0000
Message-ID: <509596.c4267804380@nixpkgs.nixlore.dev>
In-Reply-To: <509596@nixpkgs.nixlore.dev>
References: <509596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509596#issuecomment-4267804380
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The ISO is still failing for me, I'm afraid.  Building `linux-7.0-modules-shrunk`:
```
root module: pata_qdi
modprobe: FATAL: Module pata_qdi not found in directory /nix/store/HASH-linux-7.0-modules/lib/modules/7.0.0
```
