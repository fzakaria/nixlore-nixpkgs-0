From: "imnotpoz" <imnotpoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] everforest-gtk-theme: Expose variants options
Date: Tue, 29 Sep 2026 15:23:24 +0000
Message-ID: <512978.c5893249542@nixpkgs.nixlore.dev>
In-Reply-To: <512978@nixpkgs.nixlore.dev>
References: <512978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512978#issuecomment-5893249542
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hey, thanks for this change!

looks very good, the only remark I have is about the default values for all the variants - I'd at least do `themeVariants ? [ "all" ]` and possibly make all the others be the full list by default so that users have access to each theme variant by default and can override it to have less if the full thing is too large, what do you think about that?
