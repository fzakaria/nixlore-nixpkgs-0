From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] incus-lts: 7.0.2 -> 7.0.2-unstable-2026-11-27
Date: Fri, 27 Nov 2026 14:07:11 +0000
Message-ID: <594056.c7220364354@nixpkgs.nixlore.dev>
In-Reply-To: <594056@nixpkgs.nixlore.dev>
References: <594056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594056#issuecomment-7220364354
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm kinda willing to roll the dice at this point (as long as the test is working).
Haven't checked the diff to a patch based solution though.

The only alternative i'm seeing is to drop LTS altogether.

I'm not willing to try to make probably at least 2015 lines of additional patch declarations work smoothly: https://github.com/NixOS/nixpkgs/commit/e7b9c058df2cc893d7860d34625fc0578bb31083

That is simply not maintainable.
