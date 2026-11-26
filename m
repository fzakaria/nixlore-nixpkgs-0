From: "cktiel" <cktiel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vivaldi: when uaing a VPN vivaldi appears to require a build dependency on a font served by a site that blocks or limits VPNs
Date: Thu, 26 Nov 2026 19:09:08 +0000
Message-ID: <593420.c7201250269@nixpkgs.nixlore.dev>
In-Reply-To: <593420@nixpkgs.nixlore.dev>
References: <593420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/593420#issuecomment-7201250269
X-GitHub-Login: cktiel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yep, that did it. I'll update the details to reflect this. Still, it kinda sucks I can only upgrade my computer and my work broswer when off of a VPN.
> 
> Is there any chance we can package and serve those fonts from a different source?

Yeah, I'm pretty sure #593521 is going to get merged. Its a downgrade but i think its still for the better considering the weird unfree license these fonts use. Also, IMO, pulling source files from internetarchive just feels wrong.
