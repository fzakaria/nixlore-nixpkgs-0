From: "ungeskriptet" <ungeskriptet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: traccar: evaluate use of minimal jdk
Date: Sun, 12 Jul 2026 13:17:27 +0000
Message-ID: <522507.c4951318700@nixpkgs.nixlore.dev>
In-Reply-To: <522507@nixpkgs.nixlore.dev>
References: <522507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/522507#issuecomment-4951318700
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like `jdk.crypto.ec` was needed as well, otherwise the following error would show up when sharing a device:
```
java.security.NoSuchAlgorithmException: EC KeyFactory not available
```
