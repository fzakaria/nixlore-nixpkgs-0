From: "robertkirkman" <robertkirkman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: megacmd: Crash after typing commands
Date: Tue, 11 Nov 2025 15:18:33 +0000
Message-ID: <459126.c3517410361@nixpkgs.nixlore.dev>
In-Reply-To: <459126@nixpkgs.nixlore.dev>
References: <459126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/459126#issuecomment-3517410361
X-GitHub-Login: robertkirkman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't use NixOS, but I found this issue while experiencing this problem on Android.

When I copied and pasted this patch from Arch Linux to Android and recompiled my `readline` package with this patch applied, the crash stopped happening for me.

https://gitlab.archlinux.org/archlinux/packaging/packages/readline/-/blob/c27f6349cc3e3446187666821602b2d8e85f7960/8.3.0-display-null-prompt.patch

since NixOS is not the same as Arch Linux or Android, I'm not sure if the same patch is also relevant here or not, but I thought I should mention it just in case it ends up helping.
