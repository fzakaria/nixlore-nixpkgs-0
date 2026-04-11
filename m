From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] davinci-resolve(-studio): install/fix auxillary applications and udev rules
Date: Sat, 11 Apr 2026 17:54:14 +0000
Message-ID: <508039.c4229896692@nixpkgs.nixlore.dev>
In-Reply-To: <508039@nixpkgs.nixlore.dev>
References: <508039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508039#issuecomment-4229896692
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The BRAW player crashes immediately after launch on my Gnome Wayland system. This is the only message in the terminal:

Interesting. I never managed to even get resolve itself to work on Wayland, so perhaps it's related to those issues? Regardless, I think this is an upstream issue, and I don't want to fix it in this PR, since I think some of the Wayland issues are better addressed elsewhere after this merges.

> I think the wrapper and desktop entry for it should be excluded in the standard variant.

~The remote monitor is - according to my non-exhaustive research as a non-user of it - a paid only feature. I.e. my understand is you need a studio license to use it.~ Ah I see what you mean! Yes, agree. Honestly I thought I had already done that, good catch, I'll fix that.
