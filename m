From: "barsikus007" <barsikus007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] airgeddon: 11.52 -> 12.10
Date: Thu, 29 Jan 2026 15:09:46 +0000
Message-ID: <458631.c3818302117@nixpkgs.nixlore.dev>
In-Reply-To: <458631@nixpkgs.nixlore.dev>
References: <458631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458631#issuecomment-3818302117
X-GitHub-Login: barsikus007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have similar issue on 11.52
```shell
/nix/store/r0hd4g3w8mc9i8ijrrjc578a724dcqzc-airgeddon-11.52/bin/.airgeddon-wrapped: line 17465: /nix/store/r0hd4g3w8mc9i8ijrrjc578a724dcqzc-airgeddon-11.52/bin/.airgeddonrc: Read-only file system
/nix/store/r0hd4g3w8mc9i8ijrrjc578a724dcqzc-airgeddon-11.52/bin/.airgeddon-wrapped: line 17465: /nix/store/r0hd4g3w8mc9i8ijrrjc578a724dcqzc-airgeddon-11.52/bin/.airgeddonrc: Read-only file system
/nix/store/r0hd4g3w8mc9i8ijrrjc578a724dcqzc-airgeddon-11.52/bin/.airgeddon-wrapped: line 17465: /nix/store/r0hd4g3w8mc9i8ijrrjc578a724dcqzc-airgeddon-11.52/bin/.airgeddonrc: Read-only file system
/nix/store/r0hd4g3w8mc9i8ijrrjc578a724dcqzc-airgeddon-11.52/bin/.airgeddon-wrapped: line 17465: /nix/store/r0hd4g3w8mc9i8ijrrjc578a724dcqzc-airgeddon-11.52/bin/.airgeddonrc: Read-only file system
/nix/store/r0hd4g3w8mc9i8ijrrjc578a724dcqzc-airgeddon-11.52/bin/.airgeddon-wrapped: line 17465: /nix/store/r0hd4g3w8mc9i8ijrrjc578a724dcqzc-airgeddon-11.52/bin/.airgeddonrc: Read-only file system
/nix/store/r0hd4g3w8mc9i8ijrrjc578a724dcqzc-airgeddon-11.52/bin/.airgeddon-wrapped: line 17465: /nix/store/r0hd4g3w8mc9i8ijrrjc578a724dcqzc-airgeddon-11.52/bin/.airgeddonrc: Read-only file system
/nix/store/r0hd4g3w8mc9i8ijrrjc578a724dcqzc-airgeddon-11.52/bin/.airgeddon-wrapped: line 17465: /nix/store/r0hd4g3w8mc9i8ijrrjc578a724dcqzc-airgeddon-11.52/bin/.airgeddonrc: Read-only file system
/nix/store/r0hd4g3w8mc9i8ijrrjc578a724dcqzc-airgeddon-11.52/bin/.airgeddon-wrapped: line 17465: /nix/store/r0hd4g3w8mc9i8ijrrjc578a724dcqzc-airgeddon-11.52/bin/.airgeddonrc: Read-only file system
/nix/store/r0hd4g3w8mc9i8ijrrjc578a724dcqzc-airgeddon-11.52/bin/.airgeddon-wrapped: line 17465: /nix/store/r0hd4g3w8mc9i8ijrrjc578a724dcqzc-airgeddon-11.52/bin/.airgeddonrc: Read-only file system
/nix/store/r0hd4g3w8mc9i8ijrrjc578a724dcqzc-airgeddon-11.52/bin/.airgeddon-wrapped: line 17465: /nix/store/r0hd4g3w8mc9i8ijrrjc578a724dcqzc-airgeddon-11.52/bin/.airgeddonrc: Read-only file system
/nix/store/r0hd4g3w8mc9i8ijrrjc578a724dcqzc-airgeddon-11.52/bin/.airgeddon-wrapped: line 17465: /nix/store/r0hd4g3w8mc9i8ijrrjc578a724dcqzc-airgeddon-11.52/bin/.airgeddonrc: Read-only file system
/nix/store/r0hd4g3w8mc9i8ijrrjc578a724dcqzc-airgeddon-11.52/bin/.airgeddon-wrapped: line 17465: /nix/store/r0hd4g3w8mc9i8ijrrjc578a724dcqzc-airgeddon-11.52/bin/.airgeddonrc: Read-only file system
/nix/store/r0hd4g3w8mc9i8ijrrjc578a724dcqzc-airgeddon-11.52/bin/.airgeddon-wrapped: line 17465: /nix/store/r0hd4g3w8mc9i8ijrrjc578a724dcqzc-airgeddon-11.52/bin/.airgeddonrc: Read-only file system
/nix/store/r0hd4g3w8mc9i8ijrrjc578a724dcqzc-airgeddon-11.52/bin/.airgeddon-wrapped: line 17465: /nix/store/r0hd4g3w8mc9i8ijrrjc578a724dcqzc-airgeddon-11.52/bin/.airgeddonrc: Read-only file system
/nix/store/r0hd4g3w8mc9i8ijrrjc578a724dcqzc-airgeddon-11.52/bin/.airgeddon-wrapped: line 17465: /nix/store/r0hd4g3w8mc9i8ijrrjc578a724dcqzc-airgeddon-11.52/bin/.airgeddonrc: Read-only file system
/nix/store/r0hd4g3w8mc9i8ijrrjc578a724dcqzc-airgeddon-11.52/bin/.airgeddon-wrapped: line 17465: /nix/store/r0hd4g3w8mc9i8ijrrjc578a724dcqzc-airgeddon-11.52/bin/.airgeddonrc: Read-only file system
grep: /nix/store/r0hd4g3w8mc9i8ijrrjc578a724dcqzc-airgeddon-11.52/bin/.airgeddonrc: No such file or directory
grep: /nix/store/r0hd4g3w8mc9i8ijrrjc578a724dcqzc-airgeddon-11.52/bin/.airgeddonrc: No such file or directory
grep: /nix/store/r0hd4g3w8mc9i8ijrrjc578a724dcqzc-airgeddon-11.52/bin/.airgeddonrc: No such file or directory
grep: /nix/store/r0hd4g3w8mc9i8ijrrjc578a724dcqzc-airgeddon-11.52/bin/.airgeddonrc: No such file or directory
grep: /nix/store/r0hd4g3w8mc9i8ijrrjc578a724dcqzc-airgeddon-11.52/bin/.airgeddonrc: No such file or directory
grep: /nix/store/r0hd4g3w8mc9i8ijrrjc578a724dcqzc-airgeddon-11.52/bin/.airgeddonrc: No such file or directory
grep: /nix/store/r0hd4g3w8mc9i8ijrrjc578a724dcqzc-airgeddon-11.52/bin/.airgeddonrc: No such file or directory
grep: /nix/store/r0hd4g3w8mc9i8ijrrjc578a724dcqzc-airgeddon-11.52/bin/.airgeddonrc: No such file or directory
grep: /nix/store/r0hd4g3w8mc9i8ijrrjc578a724dcqzc-airgeddon-11.52/bin/.airgeddonrc: No such file or directory
grep: /nix/store/r0hd4g3w8mc9i8ijrrjc578a724dcqzc-airgeddon-11.52/bin/.airgeddonrc: No such file or directory
grep: /nix/store/r0hd4g3w8mc9i8ijrrjc578a724dcqzc-airgeddon-11.52/bin/.airgeddonrc: No such file or directory
grep: /nix/store/r0hd4g3w8mc9i8ijrrjc578a724dcqzc-airgeddon-11.52/bin/.airgeddonrc: No such file or directory
grep: /nix/store/r0hd4g3w8mc9i8ijrrjc578a724dcqzc-airgeddon-11.52/bin/.airgeddonrc: No such file or directory
grep: /nix/store/r0hd4g3w8mc9i8ijrrjc578a724dcqzc-airgeddon-11.52/bin/.airgeddonrc: No such file or directory
grep: /nix/store/r0hd4g3w8mc9i8ijrrjc578a724dcqzc-airgeddon-11.52/bin/.airgeddonrc: No such file or directory
grep: /nix/store/r0hd4g3w8mc9i8ijrrjc578a724dcqzc-airgeddon-11.52/bin/.airgeddonrc: No such file or directory
********************************** airgeddon *********************************** 
Error. Language strings file not found 

airgeddon will try to download the language strings file... 
Press [Enter] key to continue...  
```
