From: "fliiiix" <fliiiix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ripe-atlas-software-probe: init at 5120
Date: Wed, 14 Jan 2026 12:49:05 +0000
Message-ID: <462627.c3749419518@nixpkgs.nixlore.dev>
In-Reply-To: <462627@nixpkgs.nixlore.dev>
References: <462627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462627#issuecomment-3749419518
X-GitHub-Login: fliiiix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One other thing i noticed as well is that `ssh` is hardcoded to `/usr/bin/ssh` in the `linux-functions.sh` script which needs to be fixed as well i think (i tried something without luck the service oom after that :see_no_evil: )
