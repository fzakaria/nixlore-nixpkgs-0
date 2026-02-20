From: "mfsch" <mfsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zeroad: 0.27.1 -> 0.28.0
Date: Fri, 20 Feb 2026 15:49:23 +0000
Message-ID: <492298.c3935693309@nixpkgs.nixlore.dev>
In-Reply-To: <492298@nixpkgs.nixlore.dev>
References: <492298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492298#issuecomment-3935693309
X-GitHub-Login: mfsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just saw that the patch is also included in the [0ad repo](https://gitea.wildfiregames.com/0ad/0ad/src/branch/main/libraries/source/spidermonkey/patches/FixExtraGCTracing.diff). Should we be applying all those patches in nixpkgs? I guess the goal would be to not have a separate spidermonkey_128 just for zeroad, but if we need to apply patches anyway it might make sense to try applying all those patches?
