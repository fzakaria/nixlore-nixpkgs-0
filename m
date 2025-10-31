From: "dennisoderwald" <dennisoderwald@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: incus: VM agent isn't currently running (>= 6.17) [incus-agent is not longer available]
Date: Fri, 31 Oct 2025 00:20:35 +0000
Message-ID: <457018.c3470790106@nixpkgs.nixlore.dev>
In-Reply-To: <457018@nixpkgs.nixlore.dev>
References: <457018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/457018#issuecomment-3470790106
X-GitHub-Login: dennisoderwald
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have now changed a host to NixOS-Unstable for testing purposes, and the Incus Agent is running again. However, within the NixOS shell (via web interface), I am not getting a Bash session, but rather a sh session. The problem occurs with public images, but I don't know whether it's an Incus or Nix problem.

Okay, this only happens with NixOS images... Ubuntu, for example, starts the normal Bash... now you might think that it could be due to the NixOS images from Incus, but even my images, which have been unchanged for months, now start a sh session instead of a Bash. Do you have any idea why this is happening?
