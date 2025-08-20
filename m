From: "JianleiZhang" <JianleiZhang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: joplin-desktop: The incorrect time zone was used
Date: Wed, 20 Aug 2025 13:28:58 +0000
Message-ID: <431447.c3206348988@nixpkgs.nixlore.dev>
In-Reply-To: <431447@nixpkgs.nixlore.dev>
References: <431447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/431447#issuecomment-3206348988
X-GitHub-Login: JianleiZhang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Unable to repro this. I imagine the time it's reporting is Joplin's default (Joplin Missouri is in a GMT-5 timezone) 🤔 What's your config.time.timezone setting, and your config.i18n settings?

time.timeZone = "Asia/Shanghai";
i18n.defaultLocale = lib.mkForce "zh_CN.UTF-8";
