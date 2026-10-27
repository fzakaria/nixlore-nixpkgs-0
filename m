From: "Daholli" <Daholli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vlc: update ffmpeg in accordance with upstream
Date: Tue, 27 Oct 2026 14:16:21 +0000
Message-ID: <579228.c6444348036@nixpkgs.nixlore.dev>
In-Reply-To: <579228@nixpkgs.nixlore.dev>
References: <579228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579228#issuecomment-6444348036
X-GitHub-Login: Daholli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> VLC is already on 3.0.24 going to ffmpeg8 is fine, there are some other things I had on my radar to do with this package and this was one. The security implications are however weaker than you have made it out to be, I see some random leaf packages are broke not related to this though.

yeah there are not crazy security implications there, but there are 21 related CVEs fixed by this bump, which is why I added the security label
