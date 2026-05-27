From: "norpol" <norpol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] _1password-gui: 8.12.12 -> 8.12.21
Date: Wed, 27 May 2026 18:56:18 +0000
Message-ID: <522452.c4557702563@nixpkgs.nixlore.dev>
In-Reply-To: <522452@nixpkgs.nixlore.dev>
References: <522452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522452#issuecomment-4557702563
X-GitHub-Login: norpol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you @bdd for the investigation and later fix. The issue has also been confirmed by 1Password

https://1password-devs.slack.com/archives/C032J2T4R6J/p1779894495320779?thread_ts=1779528294.901299&cid=C032J2T4R6J

> While attempting to fix a release failure on another platform our team also re-packaged and released 1Password for Linux “tar”. As this was on a re-build, only the build number incremented (instead of the version number 8.12.21). The team is aware that this caused confusion and is discussing how to best handle this situation in the future.
