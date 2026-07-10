From: "tadfisher" <tadfisher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/nixos-init: boot time regression (1s slower)
Date: Fri, 10 Jul 2026 00:25:25 +0000
Message-ID: <539843.c4930782972@nixpkgs.nixlore.dev>
In-Reply-To: <539843@nixpkgs.nixlore.dev>
References: <539843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/539843#issuecomment-4930782972
X-GitHub-Login: tadfisher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suspect you were using the scripted initrd before, which couldn't be tracked by systemd-analyze. Now that the systemd initrd is the default, it can be tracked by systemd-analyze.

I suggest timing the boot with a stopwatch.
