From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: fix ssh-generator
Date: Fri, 10 Apr 2026 20:59:17 +0000
Message-ID: <506755.c4226689222@nixpkgs.nixlore.dev>
In-Reply-To: <506755@nixpkgs.nixlore.dev>
References: <506755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506755#issuecomment-4226689222
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm confused as to why we aren't fixing an obviously invalid path. A similar invalid path fix is done the same file:
```
      --replace \
      "/usr/lib/systemd/boot/efi" \
      "$out/lib/systemd/boot/efi"
```
I thought it was standard practice in nixpkgs to fix invalid paths.
