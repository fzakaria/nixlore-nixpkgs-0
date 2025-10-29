From: "Lemm1" <Lemm1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixos no longer boots since kernel 6.17
Date: Wed, 29 Oct 2025 13:51:29 +0000
Message-ID: <449939.c3461644047@nixpkgs.nixlore.dev>
In-Reply-To: <449939@nixpkgs.nixlore.dev>
References: <449939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/449939#issuecomment-3461644047
X-GitHub-Login: Lemm1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Any update on this?
> 
> ```
> linux 6.16 was removed because it has reached its end of life upstream
> ```
@mhkarimi1383  I do believe the only known workaround right now is to downgrade to `pkgs.linuxPackages_6_12` which is LTS release.

> My conclusion so far? It must be a hardware issue, probably firmware-related. I'll upgrade my firmware in the coming days, can't afford issues at the moment. My current firmware is ~3 years old... maybe something changed.

@max06 FYI I'm using latest `linux-frimware` (20251021 version) and issue still can be replicated on my machine.
