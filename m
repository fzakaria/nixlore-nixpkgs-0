From: "spwhitton" <spwhitton@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ld-wrapper.sh: Fix the fix for #454199 & add a fast path to symlink resolution
Date: Thu, 22 Oct 2026 13:09:34 +0000
Message-ID: <566486.c6341563160@nixpkgs.nixlore.dev>
In-Reply-To: <566486@nixpkgs.nixlore.dev>
References: <566486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566486#issuecomment-6341563160
X-GitHub-Login: spwhitton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would you like a fresh PR from me then?  I was going to append some
commits trying to fix it, but it sounds like you'd prefer a fresh
branch?

Anders Kaseorg [22/Oct  6:06am -07] wrote:
> andersk left a comment (NixOS/nixpkgs#566486)
>
> I’m not sure how to evaluate the impact, but yeah, I think I’d suggest we start by reverting both #566486 and #472652 so we’re not trying to pile wrong fixes on top of each other under time pressure.

-- 
Sean Whitton
