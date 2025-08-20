From: "mushrowan" <mushrowan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: joplin-desktop: The incorrect time zone was used
Date: Wed, 20 Aug 2025 13:53:51 +0000
Message-ID: <431447.c3206448146@nixpkgs.nixlore.dev>
In-Reply-To: <431447@nixpkgs.nixlore.dev>
References: <431447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/431447#issuecomment-3206448146
X-GitHub-Login: mushrowan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can reproduce if I set time.timeZone to "Asia/Shanghai", so it may be a bug in Joplin or the library joplin is using to fetch the system timezone. Are you able to reproduce in a VM with another distro? If so it may be worth raising a bug in Joplin.
