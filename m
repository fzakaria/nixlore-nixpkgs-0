From: "kkerwin1" <kkerwin1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nvidia-drm
Date: Thu, 16 Oct 2025 22:30:06 +0000
Message-ID: <452057.c3413117440@nixpkgs.nixlore.dev>
In-Reply-To: <452057@nixpkgs.nixlore.dev>
References: <452057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/452057#issuecomment-3413117440
X-GitHub-Login: kkerwin1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had the nix-command flakes option built into my system nix config. I removed it and the nvidia options, and then rebuilt: no problems. I rebooted. Following reboot, I then added nvidia back in and tried to rebuild; I got the same error as before.
