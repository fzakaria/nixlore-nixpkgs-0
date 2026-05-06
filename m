From: "undefined-landmark" <undefined-landmark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/qbittorrent: nonempty `serverConfig` silently triggers legacy default mode
Date: Wed, 06 May 2026 09:16:05 +0000
Message-ID: <516998.c4386634775@nixpkgs.nixlore.dev>
In-Reply-To: <516998@nixpkgs.nixlore.dev>
References: <516998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/516998#issuecomment-4386634775
X-GitHub-Login: undefined-landmark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good find! Thanks for the bug report. 

So, for my own understanding:
- The services write `qBittorrent.conf`
- qBittorrent starts and finds that configuration values are missing
-  Missing values are filled
    - Somehow old defaults are used for this 
 
Do you know more about the "Legacy" defaults and/or if the defaults changed recently?
