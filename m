From: "patryk4815" <patryk4815@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pwndbg: init at 2026.07.29
Date: Thu, 03 Dec 2026 01:04:17 +0000
Message-ID: <550965.rc4778425317@nixpkgs.nixlore.dev>
In-Reply-To: <550965.patch.798094e57255@nixpkgs.nixlore.dev>
References: <550965@nixpkgs.nixlore.dev> <550965.patch.798094e57255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550965#discussion_r4778425317
X-GitHub-Login: patryk4815
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pw/pwndbg/package.nix b/pkgs/by-name/pw/pwndbg/package.nix

```suggestion
    pythonImportsCheck = [ "pwndbg" ];
```
That comment is not true, since few years. You can import "pwndbg" without gdb.
