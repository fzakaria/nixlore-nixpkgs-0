From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openssh: unable to use opensc-pkcs11.so
Date: Sun, 07 Jun 2026 19:18:44 +0000
Message-ID: <529117.c4643744297@nixpkgs.nixlore.dev>
In-Reply-To: <529117@nixpkgs.nixlore.dev>
References: <529117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/529117#issuecomment-4643744297
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Both 25.11 and 26.05 are on OpenSSH 10.3p1.

I notice you are doing this:

```
nixpkgs.url = "github:NixOS/nixpkgs/26.05";
```

Please do not pin to a release tag if you would like updates after a release comes out. Use `nixos-26.05` (the branch name) instead.
