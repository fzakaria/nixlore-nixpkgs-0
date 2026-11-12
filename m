From: "fdeitylink" <fdeitylink@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: discord-canary: fails to launch "Cannot find module 'discord_desktop_core'"
Date: Thu, 12 Nov 2026 16:29:22 +0000
Message-ID: <587050.c6829459218@nixpkgs.nixlore.dev>
In-Reply-To: <587050@nixpkgs.nixlore.dev>
References: <587050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/587050#issuecomment-6829459218
X-GitHub-Login: fdeitylink
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is due to Discord completely removing the legacy module updater in recent releases, and the new updater fails to initialize on Linux. #576234 is related, and #583412 can be amended to provide a fix
