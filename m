From: "honsunrise" <honsunrise@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ubootNanoPCT4: fix build
Date: Fri, 14 Aug 2026 06:19:13 +0000
Message-ID: <522462.c5290164574@nixpkgs.nixlore.dev>
In-Reply-To: <522462@nixpkgs.nixlore.dev>
References: <522462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522462#issuecomment-5290164574
X-GitHub-Login: honsunrise
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It’s still necessary. Based on my testing, if we remove it, the resulting image cannot boot when flashed to the eMMC using `rkdeveloptool`. Also, as mentioned in the PR, the current U-Boot package is already able to generate the correct `idbloader.img`. So, in order to eliminate unnecessary steps and simplify the build process, keeping it is still necessary.
