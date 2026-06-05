From: "Jappie3" <Jappie3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fwupd: allow fwupd-refresh user to refresh metadata via polkit
Date: Fri, 05 Jun 2026 08:09:58 +0000
Message-ID: <526476.c4629488935@nixpkgs.nixlore.dev>
In-Reply-To: <526476@nixpkgs.nixlore.dev>
References: <526476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526476#issuecomment-4629488935
X-GitHub-Login: Jappie3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You're right, I'm seeing `Metadata is up to date;` on another host without the workaround, and no error is logged there.

Doing a manual override so the service runs with `--force` & restarting it manually, I can see `Failed to obtain auth` on the machine without polkit rule, and `Authenticating...: 100.0%` on the machine with the polkit rule :)
