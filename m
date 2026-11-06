From: "nacno-toporiame" <nacno-toporiame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing Documentation: iwd with eduroam using EAP-TLS - tracking
Date: Fri, 06 Nov 2026 21:15:46 +0000
Message-ID: <583203.c6695795686@nixpkgs.nixlore.dev>
In-Reply-To: <583203@nixpkgs.nixlore.dev>
References: <583203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/583203#issuecomment-6695795686
X-GitHub-Login: nacno-toporiame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jadewilk I'd suspect the issue on your side might be yet another separate one. It would be helpful to see how iwd handles the certificate differently. The debug flags for [iwd.debug.7](https://manpages.debian.org/testing/iwd/iwd.debug.7.en.html) might help reveal more. If your institution's configuration still works with iwd on older kernels, that would certainly help as a control group.

P.S. I'm curious how you've managed to configure the network using both IWD and NetworkManager, since on my side I only have a file under `/var/lib/iwd` and not under `/etc/NetworkManager/system-connections`. If I set up from NetworkManager I still got complaints that the IWD file was missing, and when I placed the IWD file in `/var`, NetworkManager connects (or attempts to connect) without leaving a trace under `/etc'. Does NetworkManager config have an effect on IWD to begin with?
