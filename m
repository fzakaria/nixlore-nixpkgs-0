From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild-ng: pass `--no-check-sigs` when copying over `ssh-ng`
Date: Mon, 09 Nov 2026 19:06:22 +0000
Message-ID: <574160.c6748846625@nixpkgs.nixlore.dev>
In-Reply-To: <574160@nixpkgs.nixlore.dev>
References: <574160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574160#issuecomment-6748846625
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But… can ssh-ng be used at all today? You are arguing it's preferable to leave ssh-ng unusable in 99% of the usecases. That's ultimately your choice, but OK.

I remember someone adding explicitly support for `ssh-ng` since we didn't support it before (https://github.com/NixOS/nixpkgs/pull/499820). So I assume it is working for someone the way it currently is, unless `--no-sig-checks` is a new flag.

> I can add such a flag if you are willing to take it.

Adding as an environment variable would probably be the easiest way to get this merged, especially if there is some way to remove it later.
