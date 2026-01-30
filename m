From: "lonyelon" <lonyelon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/display-managers: move "generic" DM unit to its own option set
Date: Fri, 30 Jan 2026 15:58:22 +0000
Message-ID: <480050.c3824444781@nixpkgs.nixlore.dev>
In-Reply-To: <480050@nixpkgs.nixlore.dev>
References: <480050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480050#issuecomment-3824444781
X-GitHub-Login: lonyelon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello! this broke my system! It is now stuck at "Reached target Graphical Interface.":
```
# possible first bad commit: [7549efbb3efedc1941092e8c32e6f53063e217b3] nixos/display-managers: move "generic" DM unit to its own option set (#480050)
# possible first bad commit: [e49259f4897ca2125de90f7b9eff7b431aea5710] nixos/display-managers: move "generic" DM unit to its own option set
```

What do I need to change in my config?
