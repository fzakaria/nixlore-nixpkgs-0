From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: signal-desktop: fails to start from master (c87bac051e49) with missing module
Date: Tue, 24 Feb 2026 14:34:00 +0000
Message-ID: <492121.c3952420021@nixpkgs.nixlore.dev>
In-Reply-To: <492121@nixpkgs.nixlore.dev>
References: <492121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/492121#issuecomment-3952420021
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not sure if it is appropriate to re-open this issue or make a new one or what, but this error has made its way into nix stable.

Can you explain in more detail? I just checked out nixos-25.11 (e764fc9a405871f1f6ca3d1394fb422e0a0c3951), and `signal-desktop` starts. We didn't backport the breaking pnpm bump, so it shouldn't fail with the same cause.

If it's related to this specific issue it's fine to reopen, but likely you are facing a different error.
