From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ocp: init at 3.5.0, ancient: init at 2.3.0
Date: Tue, 10 Nov 2026 01:16:52 +0000
Message-ID: <539709.c6756086146@nixpkgs.nixlore.dev>
In-Reply-To: <539709@nixpkgs.nixlore.dev>
References: <539709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539709#issuecomment-6756086146
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[20](https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/42695476005/job/129426185377#step:6:1722)
  ocp> checking for freetype2... yes
  ocp> checking for /nix/store/k2crxsvyhb5h8dzpnpdla41c665h77sq-ocp-3.5.0/share/fonts/truetype/unifont/unifont.ttf... no
  ocp> checking for /nix/store/jfl6ifvby7y7dd06pd9yiw6f0phhhkaf-unifont-18.0.01/share/fonts/opentype/unifont.otf... no
  ocp> checking for /nix/store/k2crxsvyhb5h8dzpnpdla41c665h77sq-ocp-3.5.0/share/fonts/truetype/unifont/unifont_upper.ttf... no
  ocp> checking for /nix/store/6ag0fq3ssfb41ypjxzg28iyqqacxvpy2-unifont_upper-16.0.03/share/fonts/opentype/unifont_upper.otf... yes
  ocp> checking for /nix/store/rbkgff0wd70s5pyaramrq9l527a83976-unifont-csur-16.0.03/share/fonts/truetype/unifont_csur.ttf... yes
  ocp> checking for /nix/store/k2crxsvyhb5h8dzpnpdla41c665h77sq-ocp-3.5.0/share/fonts/opentype/unifont/unifont_csur.otf... no
  ocp> configure: error: Unable to locate unifont.ttf/unifont.otf (needed by X11, SDL1.x/2/3). Following paths were tested:
  ocp> ${with_unifontdir_ttf}/unifont.ttf => ${datarootdir}/fonts/truetype/unifont/unifont.ttf => ${prefix}/share/fonts/truetype/unifont/unifont.ttf => /nix/store/k2crxsvyhb5h8dzpnpdla41c665h77sq-ocp-3.5.0/share/fonts/truetype/unifont/unifont.ttf
  ocp> /nix/store/jfl6ifvby7y7dd06pd9yiw6f0phhhkaf-unifont-18.0.01/share/fonts/opentype/unifont.otf
  ocp> Please use --with-unifontdir-ttf=/dir/ or
  ocp>            --with-unifontdir-otf=/dir/ or
  ocp>            --with-unifont-ttf=/dir/file or
  ocp>            --with-unifont-otf=/dir/file or
  ocp>            maybe adjust --prefix or --datarootdir
  error: Cannot build '/nix/store/1agh24arv6jkaiyvmvymzrwzlsbzq7v7-ocp-3.5.0.drv'.
 ```
