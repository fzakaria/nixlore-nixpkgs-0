From: "highghlow" <highghlow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't build x86_64-linux desktop with 32-bit pulseaudio anymore
Date: Fri, 06 Nov 2026 05:41:19 +0000
Message-ID: <581666.c6677896611@nixpkgs.nixlore.dev>
In-Reply-To: <581666@nixpkgs.nixlore.dev>
References: <581666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/581666#issuecomment-6677896611
X-GitHub-Login: highghlow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You can build off staging-next or wait for it to merge to fix this. I think my concerns have been largely addressed in this issue save for my own curiosity about why pkgsi686Linux does that.

For me it's a different issue: openjdk not being bootstrappable, which is also related to i686-linux. AFAIK not fix for that one has been merged anywhere yet.
