From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Lets use the new `installFonts` hook
Date: Mon, 02 Mar 2026 00:10:21 +0000
Message-ID: <495640.c3981363022@nixpkgs.nixlore.dev>
In-Reply-To: <495640@nixpkgs.nixlore.dev>
References: <495640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/495640#issuecomment-3981363022
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's about 70 packages
```bash
grep -r "\$out/share/fonts" pkgs --files-with-matches \
  | xargs grep --files-with-matches 'maintainers = \[ \]' {}
```
  output
```
pkgs/by-name/en/encode-sans/package.nix
pkgs/by-name/li/libre-baskerville/package.nix
pkgs/by-name/li/libre-franklin/package.nix
pkgs/by-name/li/liberastika/package.nix
pkgs/by-name/li/libre-bodoni/package.nix
pkgs/by-name/li/libre-caslon/package.nix
pkgs/by-name/rh/rhodium-libre/package.nix
pkgs/by-name/co/comic-neue/package.nix
pkgs/by-name/co/cooper-hewitt/package.nix
pkgs/by-name/xk/xkcd-font/package.nix
pkgs/by-name/sm/smiley-sans/package.nix
pkgs/by-name/hu/hubot-sans/package.nix
pkgs/by-name/ma/martian-mono/package.nix
pkgs/by-name/bo/borg-sans-mono/package.nix
pkgs/by-name/ha/hachimarupop/package.nix
pkgs/by-name/ir/ir-standard-fonts/package.nix
pkgs/by-name/fr/fraunces/package.nix
pkgs/by-name/fr/freefont_ttf/package.nix
pkgs/by-name/tt/ttf-envy-code-r/package.nix
pkgs/by-name/ji/jigmo/package.nix
pkgs/by-name/be/behdad-fonts/package.nix
pkgs/by-name/sn/sn-pro/package.nix
pkgs/by-name/pu/public-sans/package.nix
pkgs/by-name/br/bront_fonts/package.nix
pkgs/by-name/fo/font-bitstream-type1/package.nix
pkgs/by-name/cr/creep/package.nix
pkgs/by-name/me/meslo-lg/package.nix
pkgs/by-name/ia/ia-writer-duospace/package.nix
pkgs/by-name/sa/sahel-fonts/package.nix
pkgs/by-name/sa/samim-fonts/package.nix
pkgs/by-name/ag/agave/package.nix
pkgs/by-name/ni/nika-fonts/package.nix
pkgs/by-name/lu/luculent/package.nix
pkgs/by-name/mo/monaspace/package.nix
pkgs/by-name/do/dosis/package.nix
pkgs/by-name/sp/spleen/package.nix
pkgs/by-name/vv/vvvvvv/package.nix
pkgs/by-name/no/nomnatong/package.nix
pkgs/by-name/an/ankacoder-condensed/package.nix
pkgs/by-name/an/ankacoder/package.nix
pkgs/by-name/_3/_3270font/package.nix
pkgs/by-name/xi/xits-math/package.nix
pkgs/by-name/su/sudo-font/package.nix
pkgs/by-name/fg/fg-virgil/package.nix
pkgs/by-name/fi/fira-code-symbols/package.nix
pkgs/by-name/la/lalezar-fonts/package.nix
pkgs/by-name/la/last-resort/package.nix
pkgs/by-name/ne/newcomputermodern/package.nix
pkgs/by-name/wo/work-sans/package.nix
pkgs/by-name/ex/excalifont/package.nix
pkgs/by-name/ti/times-newer-roman/package.nix
pkgs/by-name/ga/gandom-fonts/package.nix
pkgs/by-name/ga/garamond-libre/package.nix
pkgs/by-name/ca/catamaran/package.nix
pkgs/by-name/ca/carlito/package.nix
pkgs/by-name/ca/cabin/package.nix
pkgs/by-name/va/vazir-fonts/package.nix
pkgs/by-name/of/office-code-pro/package.nix
pkgs/by-name/na/nanum-gothic-coding/package.nix
pkgs/by-name/na/national-park-typeface/package.nix
pkgs/by-name/na/nahid-fonts/package.nix
pkgs/by-name/ge/gentium-book-basic/package.nix
pkgs/by-name/de/departure-mono/package.nix
pkgs/by-name/ch/cherry/package.nix
pkgs/by-name/d2/d2coding/package.nix
pkgs/by-name/re/redhat-official-fonts/package.nix
pkgs/by-name/pa/parastoo-fonts/package.nix
pkgs/by-name/sh/shabnam-fonts/package.nix
pkgs/by-name/he/hermit/package.nix
pkgs/data/fonts/tex-gyre/default.nix
```
Note that they might be false positive, since i just based myself on a basic grep
