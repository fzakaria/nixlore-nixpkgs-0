From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cdrdao: 1.2.5 -> 1.2.6
Date: Tue, 23 Dec 2025 02:27:59 +0000
Message-ID: <472764.c3684822754@nixpkgs.nixlore.dev>
In-Reply-To: <472764@nixpkgs.nixlore.dev>
References: <472764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472764#issuecomment-3684822754
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## srcbot: Source verification passed

- PR: #472764
- Attribute: `cdrdao`
- System: `x86_64-linux`

### Step 1: Build Source (`.src`)

- **Command**: `nix build --print-build-logs --no-link --substituters '' --impure --expr '(import /home/jrestivo/dev/nixpkgs { system = "x86_64-linux"; config = { allowUnfree = true; }; }).cdrdao.src'`
- **Status**: Exit Code: 0

Source Build Logs
```
this derivation will be built:
  /nix/store/33hx92j4mcvvvvnhzrz3xcqfl2ppv6j7-source.drv
building '/nix/store/33hx92j4mcvvvvnhzrz3xcqfl2ppv6j7-source.drv'...
source> structuredAttrs is enabled
source> 
source> trying https://github.com/cdrdao/cdrdao/archive/refs/tags/rel_1_2_6.tar.gz
source>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
source>                                  Dload  Upload   Total   Spent    Left  Speed
source>   0     0   0     0   0     0     0     0  --:--:-- --:--:-- --:--:--     0
source> 100 856060   0 856060   0     0  1421k     0  --:--:-- --:--:-- --:--:--  2923k
source> unpacking source archive /build/download.tar.gz

```
### Step 2: Build Package

- **Command**: `nix build --print-build-logs --no-link --impure --expr '(import /home/jrestivo/dev/nixpkgs { system = "x86_64-linux"; config = { allowUnfree = true; }; }).cdrdao'`
- **Status**: Exit Code: 0

Package Build Logs (Last 100 lines)
```
...
cdrdao> g++ -DHAVE_CONFIG_H -I. -I..  -I./../trackdb -I./../paranoia  -DDRIVER_TABLE_FILE=\"/nix/store/q5373z0s75zpz52syg90yl82mrk4dvpc-cdrdao-1.2.6/share/cdrdao/drivers\" -g -O2  -c -o GenericMMCraw.o GenericMMCraw.cc
cdrdao> g++ -DHAVE_CONFIG_H -I. -I..  -I./../trackdb -I./../paranoia  -DDRIVER_TABLE_FILE=\"/nix/store/q5373z0s75zpz52syg90yl82mrk4dvpc-cdrdao-1.2.6/share/cdrdao/drivers\" -g -O2  -c -o PlextorReaderScan.o PlextorReaderScan.cc
cdrdao> g++ -DHAVE_CONFIG_H -I. -I..  -I./../trackdb -I./../paranoia  -DDRIVER_TABLE_FILE=\"/nix/store/q5373z0s75zpz52syg90yl82mrk4dvpc-cdrdao-1.2.6/share/cdrdao/drivers\" -g -O2  -c -o RicohMP6200.o RicohMP6200.cc
cdrdao> g++ -DHAVE_CONFIG_H -I. -I..  -I./../trackdb -I./../paranoia  -DDRIVER_TABLE_FILE=\"/nix/store/q5373z0s75zpz52syg90yl82mrk4dvpc-cdrdao-1.2.6/share/cdrdao/drivers\" -g -O2  -c -o TaiyoYuden.o TaiyoYuden.cc
cdrdao> g++ -DHAVE_CONFIG_H -I. -I..  -I./../trackdb -I./../paranoia  -DDRIVER_TABLE_FILE=\"/nix/store/q5373z0s75zpz52syg90yl82mrk4dvpc-cdrdao-1.2.6/share/cdrdao/drivers\" -g -O2  -c -o YamahaCDR10x.o YamahaCDR10x.cc
cdrdao> g++ -DHAVE_CONFIG_H -I. -I..  -I./../trackdb -I./../paranoia  -DDRIVER_TABLE_FILE=\"/nix/store/q5373z0s75zpz52syg90yl82mrk4dvpc-cdrdao-1.2.6/share/cdrdao/drivers\" -g -O2  -c -o TeacCdr55.o TeacCdr55.cc
cdrdao> g++ -DHAVE_CONFIG_H -I. -I..  -I./../trackdb -I./../paranoia  -DDRIVER_TABLE_FILE=\"/nix/store/q5373z0s75zpz52syg90yl82mrk4dvpc-cdrdao-1.2.6/share/cdrdao/drivers\" -g -O2  -c -o SonyCDU920.o SonyCDU920.cc
cdrdao> g++ -DHAVE_CONFIG_H -I. -I..  -I./../trackdb -I./../paranoia  -DDRIVER_TABLE_FILE=\"/nix/store/q5373z0s75zpz52syg90yl82mrk4dvpc-cdrdao-1.2.6/share/cdrdao/drivers\" -g -O2  -c -o SonyCDU948.o SonyCDU948.cc
cdrdao> g++ -DHAVE_CONFIG_H -I. -I..  -I./../trackdb -I./../paranoia  -DDRIVER_TABLE_FILE=\"/nix/store/q5373z0s75zpz52syg90yl82mrk4dvpc-cdrdao-1.2.6/share/cdrdao/drivers\" -g -O2  -c -o ToshibaReader.o ToshibaReader.cc
cdrdao> g++ -DHAVE_CONFIG_H -I. -I..  -I./../trackdb -I./../paranoia  -DDRIVER_TABLE_FILE=\"/nix/store/q5373z0s75zpz52syg90yl82mrk4dvpc-cdrdao-1.2.6/share/cdrdao/drivers\" -g -O2  -c -o CdTextEncoder.o CdTextEncoder.cc
cdrdao> g++ -DHAVE_CONFIG_H -I. -I..  -I./../trackdb -I./../paranoia  -DDRIVER_TABLE_FILE=\"/nix/store/q5373z0s75zpz52syg90yl82mrk4dvpc-cdrdao-1.2.6/share/cdrdao/drivers\" -g -O2  -c -o Settings.o Settings.cc
cdrdao> rm -f libdao.a
cdrdao> ar cr libdao.a main.o dao.o port.o data.o CdrDriver.o CDD2600Base.o CDD2600.o PlextorReader.o GenericMMC.o SubChannel.o PQSubChannel16.o PWSubChannel96.o PQChannelEncoder.o GenericMMCraw.o PlextorReaderScan.o RicohMP6200.o TaiyoYuden.o YamahaCDR10x.o TeacCdr55.o SonyCDU920.o SonyCDU948.o ToshibaReader.o CdTextEncoder.o Settings.o ScsiIf-linux.o sg_err.o
cdrdao> ranlib libdao.a
cdrdao> g++ -DDRIVER_TABLE_FILE=\"/nix/store/q5373z0s75zpz52syg90yl82mrk4dvpc-cdrdao-1.2.6/share/cdrdao/drivers\" -g -O2    -o cdrdao main.o ./libdao.a ../paranoia/libcdda_paranoia.a ../trackdb/libtrackdb.a -L/nix/store/r5wx3g1ykx0fr1f9zvqp7clc0jpzlx58-libmad-0.15.1b/lib -lmad -L/nix/store/5yz401mldgwqfag7b6wi6pn8x3ybhd33-libvorbis-1.3.7/lib -lvorbisfile -L/nix/store/gmirafcsqhfi2zhn0xh2v3ykp5gdzhf1-libao-1.2.2/lib -lao
cdrdao> make[2]: Leaving directory '/build/source/dao'
cdrdao> make[2]: Entering directory '/build/source'
cdrdao> make[2]: Leaving directory '/build/source'
cdrdao> make[1]: Leaving directory '/build/source'
cdrdao> buildPhase completed in 37 seconds
cdrdao> Running phase: installPhase
cdrdao> install flags: SHELL=/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/bash RM=rm LN=ln MV=mv install
cdrdao> Making install in pccts
cdrdao> make[1]: Entering directory '/build/source/pccts'
cdrdao> Making install in antlr
cdrdao> make[2]: Entering directory '/build/source/pccts/antlr'
cdrdao> make[3]: Entering directory '/build/source/pccts/antlr'
cdrdao> make[3]: Nothing to be done for 'install-exec-am'.
cdrdao> make[3]: Nothing to be done for 'install-data-am'.
cdrdao> make[3]: Leaving directory '/build/source/pccts/antlr'
cdrdao> make[2]: Leaving directory '/build/source/pccts/antlr'
cdrdao> Making install in dlg
cdrdao> make[2]: Entering directory '/build/source/pccts/dlg'
cdrdao> make[3]: Entering directory '/build/source/pccts/dlg'
cdrdao> make[3]: Nothing to be done for 'install-exec-am'.
cdrdao> make[3]: Nothing to be done for 'install-data-am'.
cdrdao> make[3]: Leaving directory '/build/source/pccts/dlg'
cdrdao> make[2]: Leaving directory '/build/source/pccts/dlg'
cdrdao> make[2]: Entering directory '/build/source/pccts'
cdrdao> make[3]: Entering directory '/build/source/pccts'
cdrdao> make[3]: Nothing to be done for 'install-exec-am'.
cdrdao> make[3]: Nothing to be done for 'install-data-am'.
cdrdao> make[3]: Leaving directory '/build/source/pccts'
cdrdao> make[2]: Leaving directory '/build/source/pccts'
cdrdao> make[1]: Leaving directory '/build/source/pccts'
cdrdao> Making install in trackdb
cdrdao> make[1]: Entering directory '/build/source/trackdb'
cdrdao> make[2]: Entering directory '/build/source/trackdb'
cdrdao> make[2]: Nothing to be done for 'install-exec-am'.
cdrdao> make[2]: Nothing to be done for 'install-data-am'.
cdrdao> make[2]: Leaving directory '/build/source/trackdb'
cdrdao> make[1]: Leaving directory '/build/source/trackdb'
cdrdao> Making install in utils
cdrdao> make[1]: Entering directory '/build/source/utils'
cdrdao> make[2]: Entering directory '/build/source/utils'
cdrdao>  /nix/store/imad8dvhp77h0pjbckp6wvmnyhp8dpgg-coreutils-9.8/bin/mkdir -p '/nix/store/q5373z0s75zpz52syg90yl82mrk4dvpc-cdrdao-1.2.6/bin'
cdrdao>   /nix/store/imad8dvhp77h0pjbckp6wvmnyhp8dpgg-coreutils-9.8/bin/install -c toc2cue cue2toc toc2cddb '/nix/store/q5373z0s75zpz52syg90yl82mrk4dvpc-cdrdao-1.2.6/bin'
cdrdao>  /nix/store/imad8dvhp77h0pjbckp6wvmnyhp8dpgg-coreutils-9.8/bin/mkdir -p '/nix/store/q5373z0s75zpz52syg90yl82mrk4dvpc-cdrdao-1.2.6/share/man/man1'
cdrdao>  /nix/store/imad8dvhp77h0pjbckp6wvmnyhp8dpgg-coreutils-9.8/bin/install -c -m 644 cue2toc.1 toc2cddb.1 toc2cue.1 '/nix/store/q5373z0s75zpz52syg90yl82mrk4dvpc-cdrdao-1.2.6/share/man/man1'
cdrdao> make[2]: Leaving directory '/build/source/utils'
cdrdao> make[1]: Leaving directory '/build/source/utils'
cdrdao> Making install in paranoia
cdrdao> make[1]: Entering directory '/build/source/paranoia'
cdrdao> make[2]: Entering directory '/build/source/paranoia'
cdrdao> make[2]: Nothing to be done for 'install-exec-am'.
cdrdao> make[2]: Nothing to be done for 'install-data-am'.
cdrdao> make[2]: Leaving directory '/build/source/paranoia'
cdrdao> make[1]: Leaving directory '/build/source/paranoia'
cdrdao> Making install in dao
cdrdao> make[1]: Entering directory '/build/source/dao'
cdrdao> make[2]: Entering directory '/build/source/dao'
cdrdao>  /nix/store/imad8dvhp77h0pjbckp6wvmnyhp8dpgg-coreutils-9.8/bin/mkdir -p '/nix/store/q5373z0s75zpz52syg90yl82mrk4dvpc-cdrdao-1.2.6/bin'
cdrdao>   /nix/store/imad8dvhp77h0pjbckp6wvmnyhp8dpgg-coreutils-9.8/bin/install -c cdrdao '/nix/store/q5373z0s75zpz52syg90yl82mrk4dvpc-cdrdao-1.2.6/bin'
cdrdao>  /nix/store/imad8dvhp77h0pjbckp6wvmnyhp8dpgg-coreutils-9.8/bin/mkdir -p '/nix/store/q5373z0s75zpz52syg90yl82mrk4dvpc-cdrdao-1.2.6/share/cdrdao'
cdrdao>  /nix/store/imad8dvhp77h0pjbckp6wvmnyhp8dpgg-coreutils-9.8/bin/install -c -m 644 cdrdao.drivers '/nix/store/q5373z0s75zpz52syg90yl82mrk4dvpc-cdrdao-1.2.6/share/cdrdao'
cdrdao>  /nix/store/imad8dvhp77h0pjbckp6wvmnyhp8dpgg-coreutils-9.8/bin/mkdir -p '/nix/store/q5373z0s75zpz52syg90yl82mrk4dvpc-cdrdao-1.2.6/share/man/man1'
cdrdao>  /nix/store/imad8dvhp77h0pjbckp6wvmnyhp8dpgg-coreutils-9.8/bin/install -c -m 644 'cdrdao.man' '/nix/store/q5373z0s75zpz52syg90yl82mrk4dvpc-cdrdao-1.2.6/share/man/man1/cdrdao.1'
cdrdao> make  install-data-hook
cdrdao> make[3]: Entering directory '/build/source/dao'
cdrdao> cd /nix/store/q5373z0s75zpz52syg90yl82mrk4dvpc-cdrdao-1.2.6/share/cdrdao && \
cdrdao> mv cdrdao.drivers drivers
cdrdao> make[3]: Leaving directory '/build/source/dao'
cdrdao> make[2]: Leaving directory '/build/source/dao'
cdrdao> make[1]: Leaving directory '/build/source/dao'
cdrdao> make[1]: Entering directory '/build/source'
cdrdao> make[2]: Entering directory '/build/source'
cdrdao> make[2]: Nothing to be done for 'install-exec-am'.
cdrdao> make[2]: Nothing to be done for 'install-data-am'.
cdrdao> make[2]: Leaving directory '/build/source'
cdrdao> make[1]: Leaving directory '/build/source'
cdrdao> Running phase: fixupPhase
cdrdao> shrinking RPATHs of ELF executables and libraries in /nix/store/q5373z0s75zpz52syg90yl82mrk4dvpc-cdrdao-1.2.6
cdrdao> shrinking /nix/store/q5373z0s75zpz52syg90yl82mrk4dvpc-cdrdao-1.2.6/bin/toc2cue
cdrdao> shrinking /nix/store/q5373z0s75zpz52syg90yl82mrk4dvpc-cdrdao-1.2.6/bin/cue2toc
cdrdao> shrinking /nix/store/q5373z0s75zpz52syg90yl82mrk4dvpc-cdrdao-1.2.6/bin/toc2cddb
cdrdao> shrinking /nix/store/q5373z0s75zpz52syg90yl82mrk4dvpc-cdrdao-1.2.6/bin/cdrdao
cdrdao> checking for references to /build/ in /nix/store/q5373z0s75zpz52syg90yl82mrk4dvpc-cdrdao-1.2.6...
cdrdao> gzipping man pages under /nix/store/q5373z0s75zpz52syg90yl82mrk4dvpc-cdrdao-1.2.6/share/man/
cdrdao> patching script interpreter paths in /nix/store/q5373z0s75zpz52syg90yl82mrk4dvpc-cdrdao-1.2.6
cdrdao> stripping (with command strip and flags -S -p) in  /nix/store/q5373z0s75zpz52syg90yl82mrk4dvpc-cdrdao-1.2.6/bin
```
