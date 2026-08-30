From: "thelolcoder2007" <thelolcoder2007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `gomuks(-(web|desktop))?`: refactor
Date: Sun, 30 Aug 2026 12:08:17 +0000
Message-ID: <549626.c5468588657@nixpkgs.nixlore.dev>
In-Reply-To: <549626@nixpkgs.nixlore.dev>
References: <549626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/549626#issuecomment-5468588657
X-GitHub-Login: thelolcoder2007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I feel like there is a need for all three packages seperately:
- `gomuks` being just the Gomuks backend, without any frontend. This is useful, since other Matrix clients (example: https://git.federated.nexus/Nexus/nexus/ ) can and do use the Gomuks backend, while developing their own frontend for it, or having the frontend and the backend on different machines
- If anyone picks it up, we could have `gomuks-tui`, which is a tui frontend for the Gomuks backend, but I feel like that is the least priority
- `gomuks-web` being the web frontend, which talks to the Gomuks backend
- `gomuks-desktop` being the desktop version of the web frontend, as an alternative for the web frontend
What do you think?
