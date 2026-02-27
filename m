From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] installFonts: init hook (also migrate fonts as proof of concept)
Date: Fri, 27 Feb 2026 20:35:38 +0000
Message-ID: <484477.c3974976582@nixpkgs.nixlore.dev>
In-Reply-To: <484477@nixpkgs.nixlore.dev>
References: <484477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484477#issuecomment-3974976582
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ERRO formatter | editorconfig-checker[1]: failed to apply with options '[-disable-indent-size -disable-charset]': exit status 1
>
>pkgs/build-support/setup-hooks/install-fonts.sh:
        26-30: Wrong indent style found (tabs instead of spaces)
        32: Wrong indent style found (tabs instead of spaces)
        36: Wrong indent style found (tabs instead of spaces)
        38-43: Wrong indent style found (tabs instead of spaces)
        45-48: Wrong indent style found (tabs instead of spaces)
>
>5 errors found

CI fails because of this.

> I'd love to move this forward if possible, I know we're sort of waiting on thoughts about builder vs. hook, but the more I think about it the more I think hook is just the objectively better option because of extensibility.

Feel free to undraft the PR. This seems to have enough agreement that i would be fine with merging this one.
