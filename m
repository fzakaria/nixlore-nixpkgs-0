From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_h2o:_2.3.0.20250717_=E2=86=92_2.3.0-untagged-20?= =?utf-8?q?25-08-14?=
Date: Sat, 16 Aug 2025 19:17:55 +0000
Message-ID: <433400.rc2280558526@nixpkgs.nixlore.dev>
In-Reply-To: <433400.rc2279533529@nixpkgs.nixlore.dev>
References: <433400@nixpkgs.nixlore.dev> <433400.rc2279533529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433400#discussion_r2280558526
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/h2/h2o/package.nix b/pkgs/by-name/h2/h2o/package.nix
> @@ -23,13 +23,13 @@
>  
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "h2o";
> -  version = "2.3.0.20250717";
> +  version = "2.3.0.20250814";

There are quite a lot of other packages named this way

```console
$ rg "version = \".*\.202[3-5]\d*\""
pkgs/top-level/ruby-packages.nix
1121:    version = "0.6.20240107";

pkgs/top-level/perl-packages.nix
6759:    version = "5.20230920";
20137:    version = "2.20230112";
20158:    version = "1.20230215";
20300:    version = "1.20230911";
21646:    version = "1.20230106";
25325:    version = "1.20230216";

pkgs/by-name/in/inspec/gemset.nix
1356:    version = "0.6.20231109";

pkgs/servers/mastodon/gemset.nix
991:    version = "0.6.20240107";

pkgs/development/node-packages/node-packages.nix
39002:      version = "5.9.0-dev.20250314";

pkgs/os-specific/linux/amneziawg/default.nix
13:  version = "1.0.20240711";

pkgs/os-specific/linux/firmware/raspberrypi/default.nix
10:  version = "1.20250430";

pkgs/os-specific/linux/rtl8192eu/default.nix
16:  version = "${kernel.version}-4.4.1.20250504";

pkgs/desktops/lomiri/qml/qqc2-suru-style/default.nix
13:  version = "0.20230630";

pkgs/by-name/za/zammad/gemset.nix
984:    version = "0.6.20240107";

pkgs/applications/editors/emacs/elisp-packages/elpa-devel-generated.nix
6428:      version = "1.4.0.20250705.202309";

pkgs/applications/editors/emacs/elisp-packages/nongnu-devel-generated.nix
2297:      version = "1.6.0.0.20250311.20239";

pkgs/by-name/vp/vpsfree-client/gemset.nix
82:    version = "0.6.20240107";

pkgs/applications/editors/vscode/extensions/default.nix
1863:          version = "3.4.2025030111";
3428:          version = "0.5.2024091601";
5124:          version = "3.16.2024111106";
5142:          version = "0.58.2025022807";
5178:          version = "0.29.2024091906";
5194:          version = "0.44.2024072906";
5206:          version = "0.11.2024112703";

pkgs/applications/editors/emacs/elisp-packages/nongnu-generated.nix
5607:      version = "27.0.20250707145105";

pkgs/development/python-modules/types-mock/default.nix
10:  version = "5.2.0.20250516";

pkgs/by-name/fc/fcitx5-pinyin-minecraft/package.nix
9:  version = "0.1.20250315";

pkgs/by-name/se/selinux-refpolicy/package.nix
16:  version = "2.20250213";

pkgs/development/python-modules/types-colorama/default.nix
10:  version = "0.4.15.20240311";

pkgs/by-name/ni/niimath/package.nix
21:  version = "1.0.20240905";

pkgs/by-name/ri/rime-data/package.nix
10:  version = "0.38.20231116";

pkgs/by-name/pg/pghero/gemset.nix
358:    version = "0.6.20240107";

pkgs/by-name/xc/xcode-install/gemset.nix
226:    version = "0.6.20240107";

pkgs/by-name/am/amneziawg-tools/package.nix
17:  version = "1.0.20250706";

pkgs/by-name/kr/krane/gemset.nix
105:    version = "0.6.20240107";

pkgs/by-name/wi/wireguard-tools/package.nix
17:  version = "1.0.20250521";

pkgs/by-name/cc/ccls/package.nix
13:  version = "0.20241108";

pkgs/by-name/cw/cwltool/package.nix
28:  version = "3.1.20250110105449";

pkgs/development/python-modules/types-tabulate/default.nix
10:  version = "0.9.0.20241207";

pkgs/by-name/fa/fastlane/gemset.nix
226:    version = "0.6.20240107";

pkgs/by-name/ti/tiramisu/package.nix
12:  version = "2.0.20240610";

pkgs/development/python-modules/types-pyopenssl/default.nix
10:  version = "24.1.0.20240722";

pkgs/by-name/li/libphidget22/package.nix
10:  version = "1.22.20250714";

pkgs/by-name/h2/h2o/package.nix
26:  version = "2.3.0.20250814";

pkgs/by-name/uc/ucode/package.nix
12:  version = "0.0.20250529";

pkgs/by-name/di/discordchatexporter-desktop/deps.nix
34:    version = "2.1.22045.20230930";

pkgs/by-name/dc/dcm2niix/package.nix
29:  version = "1.0.20241211";

pkgs/by-name/ep/epoll-shim/package.nix
10:  version = "0.0.20240608";

pkgs/development/python-modules/types-tqdm/default.nix
11:  version = "4.67.0.20250809";

pkgs/development/compilers/yosys/plugins/symbiflow.nix
15:  version = "1.20230906";

pkgs/development/misc/newlib/default.nix
16:  version = "4.5.0.20241231";

pkgs/by-name/li/libphidget22extra/package.nix
12:  version = "1.22.20250324";

pkgs/development/python-modules/types-pillow/default.nix
9:  version = "10.2.0.20240822";

pkgs/development/python-modules/types-toml/default.nix
9:  version = "0.10.8.20240310";

pkgs/development/compilers/ghc/head.nix
2:  version = "9.13.20250428";

pkgs/development/python-modules/publicsuffixlist/default.nix
14:  version = "1.0.2.20250814";

pkgs/development/python-modules/types-beautifulsoup4/default.nix
11:  version = "4.12.0.20250516";

pkgs/tools/security/metasploit/gemset.nix
390:    version = "0.6.20240107";

pkgs/tools/misc/chef-cli/gemset.nix
450:    version = "0.6.20240107";

pkgs/development/python-modules/types-protobuf/default.nix
10:  version = "5.29.1.20250315";

pkgs/development/python-modules/types-dateutil/default.nix
10:  version = "2.9.0.20241003";

pkgs/development/python-modules/google-re2/default.nix
13:  version = "1.1.20240702";

pkgs/development/python-modules/types-psutil/default.nix
9:  version = "7.0.0.20250401";

pkgs/development/haskell-modules/hackage-packages.nix
123185:      version = "0.2.20230609";
258438:      version = "9.2.8.20230729";
258500:      version = "9.6.7.20250325";
258564:      version = "9.8.5.20250214";
258628:      version = "9.10.2.20250515";
258694:      version = "9.12.2.20250421";
258755:      version = "9.2.8.20230729";
258810:      version = "9.6.7.20250325";
258865:      version = "9.8.5.20250214";
258919:      version = "9.10.2.20250515";
258975:      version = "9.12.2.20250421";
267730:      version = "10.20250520";
268579:      version = "1.20230814";
318958:      version = "1.0.20240318";
319388:      version = "666.20250113";
387239:      version = "1.0.20231204";
430049:      version = "2.11.20250303";
430393:      version = "0.0.20250303";
573674:      version = "0.0.20230928";

pkgs/development/python-modules/types-decorator/default.nix
10:  version = "5.2.0.20250324";

pkgs/development/python-modules/policyuniverse/default.nix
10:  version = "1.5.1.20231109";

pkgs/development/python-modules/types-html5lib/default.nix
10:  version = "1.1.11.20250708";

pkgs/development/python-modules/types-setuptools/default.nix
10:  version = "78.1.0.20250329";

pkgs/development/python-modules/types-deprecated/default.nix
10:  version = "1.2.15.20250304";

pkgs/development/python-modules/types-requests/default.nix
12:  version = "2.32.4.20250611";

pkgs/development/python-modules/types-docopt/default.nix
9:  version = "0.6.11.20241107";

pkgs/development/python-modules/types-ujson/default.nix
10:  version = "5.10.0.20250326";

pkgs/development/python-modules/types-docutils/default.nix
10:  version = "0.21.0.20250809";

pkgs/development/python-modules/orgparse/default.nix
10:  version = "0.4.20231004";

pkgs/development/python-modules/types-psycopg2/default.nix
10:  version = "2.9.21.20250718";

pkgs/development/python-modules/highctidh/default.nix
10:  version = "1.0.2025051200";

pkgs/development/python-modules/types-greenlet/default.nix
10:  version = "3.2.0.20250809";

pkgs/development/python-modules/types-python-dateutil/default.nix
10:  version = "2.9.0.20241206";

pkgs/development/python-modules/types-retry/default.nix
9:  version = "0.9.9.20250322";

pkgs/development/python-modules/snscrape/default.nix
17:  version = "0.7.0.20230622";

pkgs/development/python-modules/types-pyyaml/default.nix
10:  version = "6.0.12.20250402";

pkgs/development/python-modules/schema-salad/default.nix
24:  version = "8.9.20250408123006";

pkgs/development/python-modules/types-redis/default.nix
12:  version = "4.6.0.20241004";

pkgs/development/python-modules/pycoin/default.nix
12:  version = "0.92.20241201";

pkgs/development/python-modules/types-markdown/default.nix
10:  version = "3.8.0.20250809";

pkgs/development/python-modules/types-pytz/default.nix
10:  version = "2025.2.0.20250809";
```
