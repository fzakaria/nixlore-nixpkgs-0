From: "cronyakatsuki" <cronyakatsuki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nvidia-drm
Date: Fri, 17 Oct 2025 09:39:22 +0000
Message-ID: <452057.c3414667260@nixpkgs.nixlore.dev>
In-Reply-To: <452057@nixpkgs.nixlore.dev>
References: <452057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/452057#issuecomment-3414667260
X-GitHub-Login: cronyakatsuki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I had the nix-command flakes option built into my system nix config. I removed it and the nvidia options, and then rebuilt: no problems. I rebooted. Following reboot, I then added nvidia back in and tried to rebuild; I got the same error as before.

leave the nix command options in, then rebuild and then add nvidia back in. 
What you did is remove both leaving your system in a state without the needed option so you end up getting the same error.
