From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-rebuild-ng: avoid crashing when fds are closed during switch by using `systemd-run --wait --verbose` instead of `systemd-run --pipe`
Date: Tue, 07 Apr 2026 07:34:44 +0000
Message-ID: <506897.c4197292148@nixpkgs.nixlore.dev>
In-Reply-To: <506897@nixpkgs.nixlore.dev>
References: <506897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506897#issuecomment-4197292148
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I would personally rather have us solve this problem in switch-to-configuration directly, nixos-rebuild shouldn't be the only way stc can get this fix
> 
> Does that mean you'd prefer #503032? (or perhaps do both eventually)

I definitely prefer to have the fix in switch-to-configuration instead of nixos-rebuild.
