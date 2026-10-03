From: "staticdev" <staticdev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Proton VPN: update Linux and Darwin packages
Date: Sat, 03 Oct 2026 15:08:07 +0000
Message-ID: <551532.c5970416693@nixpkgs.nixlore.dev>
In-Reply-To: <551532@nixpkgs.nixlore.dev>
References: <551532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551532#issuecomment-5970416693
X-GitHub-Login: staticdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@schembriaiden this PR is not merged since August and since then the versions of `proton-vpn` on stable (4.15.3) and unstable (4.16.5) have instability issues. I contacted as well Proton team and they said update to 4.18.5 is required for fixes. I ended up creating a separate https://github.com/NixOS/nixpkgs/pull/569789 for that and make sure it worked in all architectures. I believe it is a simpler approach to have this fixed.
