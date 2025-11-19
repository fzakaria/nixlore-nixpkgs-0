From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aws-workspaces: add missing `ffmpeg` dependency
Date: Wed, 19 Nov 2025 10:47:27 +0000
Message-ID: <456929.c3552030197@nixpkgs.nixlore.dev>
In-Reply-To: <456929@nixpkgs.nixlore.dev>
References: <456929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456929#issuecomment-3552030197
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From today (running `nixos-unstable`) it started to not work any longer (on Nixos-unstable).

The logs are at https://drive.google.com/file/d/1j58KUlV8UGvivONKQdVpCEXPmefeRsbn/view
Clean the logs with:
```
grep -w "No such file" strace.log | grep -v -e '<\.\.\. (openat|futex|ppoll|newfstatat|access) resumed>' -e 'killed by SIG(INT|KILL)'
```
Do you have an idea @RohanHart ?
