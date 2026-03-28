From: "Lippiece" <Lippiece@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] throne: 1.0.13 -> 1.1.2
Date: Sat, 28 Mar 2026 18:29:52 +0000
Message-ID: <489883.c4148575684@nixpkgs.nixlore.dev>
In-Reply-To: <489883@nixpkgs.nixlore.dev>
References: <489883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489883#issuecomment-4148575684
X-GitHub-Login: Lippiece
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also managed to run latest commit, and I'm using REALITY XHTTP. TUN is indeed unstable. One time it works, the other it doesn't, with the same settings. The xray client config itself is fine, I can use it with other clients, or this one as a proxy.

I'm not sure whether it's NixOS or upstream.

Up: after extensive testing, I managed to get TUN working. The following settings were used (question marks are for settings that may not be necessary):
- DNS
- - Remote to some encrypted DNS (my own in my case)
- - Direct to localhost
- - Local override to 1.1.1.1 (or, I guess, any other stable in your network)
- No hijack
- Routing: set remote DNS domain and the xray server's domain (from the config) to direct
- ? Disable sniffing
- ? Use Mozilla certificate store
