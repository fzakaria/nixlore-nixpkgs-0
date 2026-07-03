From: "brsvh" <brsvh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux_zen: installs vmlinuz instead of bzImage on x86_64-linux
Date: Fri, 03 Jul 2026 09:35:47 +0000
Message-ID: <535850.c4874846536@nixpkgs.nixlore.dev>
In-Reply-To: <535850@nixpkgs.nixlore.dev>
References: <535850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/535850#issuecomment-4874846536
X-GitHub-Login: brsvh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that the latest nixos-unstable no longer has this issue. I'm not sure exactly when #536173 was merged into nixos-unstable.

But I got this today (without any workaround, and with lanzaboote).

```
uname -r
7.1.2-zen1
```

Maybe you can close it after verification.
