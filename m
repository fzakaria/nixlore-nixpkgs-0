From: "bpavuk" <boulderobscura@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rizin: add `binutils` dependency
Date: Tue, 18 Nov 2025 09:53:14 +0000
Message-ID: <462846.patch.3dc4f60b2275@nixpkgs.nixlore.dev>
In-Reply-To: <462846@nixpkgs.nixlore.dev>
References: <462846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462846/commits/3dc4f60b2275b3015bd357a783b87b797704490a
X-GitHub-Login: bpavuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without `binutils`, some functionality breaks, sometimes silently,
mostly with cryptic outputs, such as:

```
bash: as: command not found
```

It is known that the `dm+` command depends on GNU Assembler, provided by
`binutils`.
---
[nixlore: this commit changes 49888 files, too many to show as a patch.]

The whole patch: https://github.com/NixOS/nixpkgs/commit/3dc4f60b2275b3015bd357a783b87b797704490a.patch
