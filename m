From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bintools-wrapper: enable `strictflexarrays1` hardening flag by default
Date: Wed, 21 Jan 2026 04:57:56 +0000
Message-ID: <473648.c3776154022@nixpkgs.nixlore.dev>
In-Reply-To: <473648@nixpkgs.nixlore.dev>
References: <473648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473648#issuecomment-3776154022
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Logs:
```
 ⋮
┃          /nix/store/5x6x6868d3axs34579hcq0j48kf5f77l-sqlite-3.51.2-dev
┃          /nix/store/ap5p72brfvgd1vk5s9ggrmjsfqj8wx4q-sqlite-3.51.2-bin
┃          /nix/store/rlc10dp6p1v3jzkhipn7n8lwpnh5jryp-sqlite-3.51.2
┃        Last 25 log lines:
┃        >     (procedure "slave_test_file" line 23)
┃        >     invoked from within
┃        > "slave_test_file $file"
┃        >     (procedure "run_tests" line 36)
┃        >     invoked from within
┃        > "run_tests veryquick -presql {} -files {/nix/var/nix/builds/nix-24627-3975004287/sqlite-src-…
┃        >     ("uplevel" body line 1)
┃        >     invoked from within
┃        > "uplevel run_tests $name $::testspec($name)"
┃        >     (procedure "run_test_suite" line 5)
┃        >     invoked from within
┃        > "run_test_suite veryquick"
┃        >     (file "/nix/var/nix/builds/nix-24627-3975004287/sqlite-src-3510200/test/veryquick.test" …
┃        >     invoked from within
┃        > "source $argv0"
┃        >     invoked from within
┃        > "if {[llength $argv]>=1} {
┃        > set argv0 [lindex $argv 0]
┃        > set argv [lrange $argv 1 end]
┃        > source $argv0
┃        > } else {
┃        > set line {}
┃        > while {![eof stdin]} {
┃        > if {$line..."
┃        > make: *** [/nix/var/nix/builds/nix-24627-3975004287/sqlite-src-3510200/main.mk:1852: tcltest…
┃        For full logs, run:
┃          nix log /nix/store/jwfb2awjy32lqhmvbh7826wv1k78z0bd-sqlite-3.51.2.drv
```
