From: "sh4k095" <sh4k095@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libvirt: virt-secret-init-encryption.service fails to start
Date: Thu, 05 Mar 2026 14:18:48 +0000
Message-ID: <496836.c4005391032@nixpkgs.nixlore.dev>
In-Reply-To: <496836@nixpkgs.nixlore.dev>
References: <496836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/496836#issuecomment-4005391032
X-GitHub-Login: sh4k095
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
virt-secret-init-encryption.service: Failed at step EXEC spawning /usr/bin/sh: No such file or directory
```
I think simply substituting `/usr/bin/sh` with `/usr/bin/env bash` in the service file would do the trick.
