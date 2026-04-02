From: "spiage" <spiage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/77] staging-nixos merge for 2026-04-02
Date: Thu, 02 Apr 2026 14:42:58 +0000
Message-ID: <506019.c4178402321@nixpkgs.nixlore.dev>
In-Reply-To: <506019@nixpkgs.nixlore.dev>
References: <506019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506019#issuecomment-4178402321
X-GitHub-Login: spiage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[187-201/201] 🌗 local-overlay-store - nix-functional-tests:stale-file-handle                        0s^M187/201 local-overlay-store - nix-functional-tests:stale-file-handle                 FAIL            0.69s >
>>> MSAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1:print_stacktrace=1 TEST_NAME=local-overlay-store/stale-file-handle _NIX_TEST_SOURCE_DIR=/build/source-patched-source/tests/functional MALLOC_PERTU>
 ✀  
stdout:
/nix/store/55vdgsrbm0583d34lylslncb1xc7yvl8-dummy
stderr:
+(stale-file-handle.sh:1) source common.sh
++(common.sh:1) source ../common/vars.sh
+++(../common/vars.sh:3) set -eu -o pipefail
+++(../common/vars.sh:5) [[ -z '' ]]
+++(../common/vars.sh:7) COMMON_VARS_SH_SOURCED=1
++++(../common/vars.sh:9) realpath /build/source-patched-source/tests/functional
+++(../common/vars.sh:9) _NIX_TEST_SOURCE_DIR=/build/source-patched-source/tests/functional
++++(../common/vars.sh:10) realpath /build/source-patched-source/tests/functional/build
+++(../common/vars.sh:10) _NIX_TEST_BUILD_DIR=/build/source-patched-source/tests/functional/build
+++++(../common/vars.sh:12) dirname ../common/vars.sh
++++(../common/vars.sh:12) readlink -f ../common
+++(../common/vars.sh:12) commonDir=/build/source-patched-source/tests/functional/common
+++(../common/vars.sh:16) source /build/source-patched-source/tests/functional/build/common/subst-vars.sh
++++(/build/source-patched-source/tests/functional/build/common/subst-vars.sh:3) [[ -z '' ]]
++++(/build/source-patched-source/tests/functional/build/common/subst-vars.sh:5) COMMON_SUBST_VARS_SH_SOURCED=1
++++(/build/source-patched-source/tests/functional/build/common/subst-vars.sh:7) bash=/nix/store/v8sa6r6q037ihghxfbwzjj4p59v2x0pv-bash-5.3p9/bin/bash
++++(/build/source-patched-source/tests/functional/build/common/subst-vars.sh:8) bindir=/nix/store/yc5il6lj7vlcr1qp9hzqz2rrzp1fhga1-nix-2.31.3+1/bin
++++(/build/source-patched-source/tests/functional/build/common/subst-vars.sh:9) coreutils=/nix/store/74sind1d6vf2bfwd7yklg8chsvzqxmmq-coreutils-9.10/bin
++++(/build/source-patched-source/tests/functional/build/common/subst-vars.sh:11) dot=
++++(/build/source-patched-source/tests/functional/build/common/subst-vars.sh:12) busybox=/nix/store/7mc37jxbh3hlsz63s6pf4qlj05h597ii-busybox-1.37.0/bin/busybox
++++(/build/source-patched-source/tests/functional/build/common/subst-vars.sh:14) version=2.31.3+1
++++(/build/source-patched-source/tests/functional/build/common/subst-vars.sh:15) system=x86_64-linux
+++(../common/vars.sh:18) : '/nix/store/yc5il6lj7vlcr1qp9hzqz2rrzp1fhga1-nix-2.31.3+1/bin /nix/store/74sind1d6vf2bfwd7yklg8chsvzqxmmq-coreutils-9.10/bin  /nix/store/v8sa6r6q037ihghxfbwzjj4p59v2x0pv-bash-5.3p9/bin>
+++(../common/vars.sh:19) export coreutils dot busybox version system
+++(../common/vars.sh:21) export PAGER=cat
+++(../common/vars.sh:21) PAGER=cat
+++(../common/vars.sh:23) source /build/source-patched-source/tests/functional/common/paths.sh
++++(/build/source-patched-source/tests/functional/common/paths.sh:3) set -eu -o pipefail
++++(/build/source-patched-source/tests/functional/common/paths.sh:5) [[ -z '' ]]
++++(/build/source-patched-source/tests/functional/common/paths.sh:7) COMMON_PATHS_SH_SOURCED=1
++++++(/build/source-patched-source/tests/functional/common/paths.sh:9) dirname /build/source-patched-source/tests/functional/common/paths.sh
+++++(/build/source-patched-source/tests/functional/common/paths.sh:9) readlink -f /build/source-patched-source/tests/functional/common
++++(/build/source-patched-source/tests/functional/common/paths.sh:9) commonDir=/build/source-patched-source/tests/functional/common
++++(/build/source-patched-source/tests/functional/common/paths.sh:12) source /build/source-patched-source/tests/functional/common/functions.sh
+++++(/build/source-patched-source/tests/functional/common/functions.sh:3) set -eu -o pipefail
+++++(/build/source-patched-source/tests/functional/common/functions.sh:5) [[ -z '' ]]
+++++(/build/source-patched-source/tests/functional/common/functions.sh:7) COMMON_FUNCTIONS_SH_SOURCED=1
+++++(/build/source-patched-source/tests/functional/common/functions.sh:350) trap onError ERR
++++(/build/source-patched-source/tests/functional/common/paths.sh:14) source /build/source-patched-source/tests/functional/build/common/subst-vars.sh
+++++(/build/source-patched-source/tests/functional/build/common/subst-vars.sh:3) [[ -z 1 ]]
++++(/build/source-patched-source/tests/functional/common/paths.sh:16) : /nix/store/v8sa6r6q037ihghxfbwzjj4p59v2x0pv-bash-5.3p9/bin/bash /nix/store/yc5il6lj7vlcr1qp9hzqz2rrzp1fhga1-nix-2.31.3+1/bin
++++(/build/source-patched-source/tests/functional/common/paths.sh:18) isTestOnNixOS
++++(/build/source-patched-source/tests/functional/common/functions.sh:10) [[ '' == 1 ]]
++++(/build/source-patched-source/tests/functional/common/paths.sh:19) export SHELL=/nix/store/v8sa6r6q037ihghxfbwzjj4p59v2x0pv-bash-5.3p9/bin/bash
++++(/build/source-patched-source/tests/functional/common/paths.sh:19) SHELL=/nix/store/v8sa6r6q037ihghxfbwzjj4p59v2x0pv-bash-5.3p9/bin/bash
++++(/build/source-patched-source/tests/functional/common/paths.sh:20) export PATH=/nix/store/yc5il6lj7vlcr1qp9hzqz2rrzp1fhga1-nix-2.31.3+1/bin:/nix/store/4gs76qly5m4zfxrpindg20p4q4w1nj1z-meson-1.10.1/bin:/nix/st>
++++(/build/source-patched-source/tests/functional/common/paths.sh:20) PATH=/nix/store/yc5il6lj7vlcr1qp9hzqz2rrzp1fhga1-nix-2.31.3+1/bin:/nix/store/4gs76qly5m4zfxrpindg20p4q4w1nj1z-meson-1.10.1/bin:/nix/store/dfc>
++++(/build/source-patched-source/tests/functional/common/paths.sh:23) [[ -n '' ]]
++++(/build/source-patched-source/tests/functional/common/paths.sh:27) DAEMON_PATH=/nix/store/yc5il6lj7vlcr1qp9hzqz2rrzp1fhga1-nix-2.31.3+1/bin:/nix/store/4gs76qly5m4zfxrpindg20p4q4w1nj1z-meson-1.10.1/bin:/nix/st>
++++(/build/source-patched-source/tests/functional/common/paths.sh:28) [[ -n '' ]]
+++(../common/vars.sh:24) source /build/source-patched-source/tests/functional/common/test-root.sh
+++++(/build/source-patched-source/tests/functional/common/test-root.sh:3) realpath /build/nix-test
++++(/build/source-patched-source/tests/functional/common/test-root.sh:3) TEST_ROOT=/build/nix-test/local-overlay-store/stale-file-handle
++++(/build/source-patched-source/tests/functional/common/test-root.sh:4) export TEST_ROOT
+++(../common/vars.sh:26) test_nix_conf_dir=/build/nix-test/local-overlay-store/stale-file-handle/etc
+++(../common/vars.sh:29) test_nix_conf=/build/nix-test/local-overlay-store/stale-file-handle/etc/nix.conf
+++(../common/vars.sh:31) export TEST_HOME=/build/nix-test/local-overlay-store/stale-file-handle/test-home
+++(../common/vars.sh:31) TEST_HOME=/build/nix-test/local-overlay-store/stale-file-handle/test-home
+++(../common/vars.sh:33) isTestOnNixOS
+++(/build/source-patched-source/tests/functional/common/functions.sh:10) [[ '' == 1 ]]
+++(../common/vars.sh:34) export NIX_STORE_DIR
++++(../common/vars.sh:35) readlink -f /build/nix-test/local-overlay-store/stale-file-handle/store
+++(../common/vars.sh:35) NIX_STORE_DIR=
+++(../common/vars.sh:37) export NIX_IGNORE_SYMLINK_STORE=1
+++(../common/vars.sh:37) NIX_IGNORE_SYMLINK_STORE=1
+++(../common/vars.sh:38) NIX_STORE_DIR=/build/nix-test/local-overlay-store/stale-file-handle/store
+++(../common/vars.sh:40) export NIX_LOCALSTATE_DIR=/build/nix-test/local-overlay-store/stale-file-handle/var
+++(../common/vars.sh:40) NIX_LOCALSTATE_DIR=/build/nix-test/local-overlay-store/stale-file-handle/var
+++(../common/vars.sh:41) export NIX_LOG_DIR=/build/nix-test/local-overlay-store/stale-file-handle/var/log/nix
+++(../common/vars.sh:41) NIX_LOG_DIR=/build/nix-test/local-overlay-store/stale-file-handle/var/log/nix
+++(../common/vars.sh:42) export NIX_STATE_DIR=/build/nix-test/local-overlay-store/stale-file-handle/var/nix
+++(../common/vars.sh:42) NIX_STATE_DIR=/build/nix-test/local-overlay-store/stale-file-handle/var/nix
+++(../common/vars.sh:43) export NIX_CONF_DIR=/build/nix-test/local-overlay-store/stale-file-handle/etc
+++(../common/vars.sh:43) NIX_CONF_DIR=/build/nix-test/local-overlay-store/stale-file-handle/etc
+++(../common/vars.sh:44) export NIX_DAEMON_SOCKET_PATH=/build/nix-test/local-overlay-store/stale-file-handle/dSocket
+++(../common/vars.sh:44) NIX_DAEMON_SOCKET_PATH=/build/nix-test/local-overlay-store/stale-file-handle/dSocket
+++(../common/vars.sh:45) unset NIX_USER_CONF_FILES
+++(../common/vars.sh:46) export _NIX_TEST_SHARED=/build/nix-test/local-overlay-store/stale-file-handle/shared
+++(../common/vars.sh:46) _NIX_TEST_SHARED=/build/nix-test/local-overlay-store/stale-file-handle/shared
+++(../common/vars.sh:47) [[ -n /nix/store ]]
+++(../common/vars.sh:48) export _NIX_TEST_NO_SANDBOX=1
+++(../common/vars.sh:48) _NIX_TEST_NO_SANDBOX=1
+++(../common/vars.sh:50) export _NIX_IN_TEST=/build/nix-test/local-overlay-store/stale-file-handle/shared
+++(../common/vars.sh:50) _NIX_IN_TEST=/build/nix-test/local-overlay-store/stale-file-handle/shared
+++(../common/vars.sh:51) export _NIX_TEST_NO_LSOF=1
+++(../common/vars.sh:51) _NIX_TEST_NO_LSOF=1
+++(../common/vars.sh:52) export NIX_REMOTE=
+++(../common/vars.sh:52) NIX_REMOTE=
+++(../common/vars.sh:56) unset NIX_PATH
+++(../common/vars.sh:57) export HOME=/build/nix-test/local-overlay-store/stale-file-handle/test-home
+++(../common/vars.sh:57) HOME=/build/nix-test/local-overlay-store/stale-file-handle/test-home
+++(../common/vars.sh:58) unset XDG_STATE_HOME
+++(../common/vars.sh:59) unset XDG_DATA_HOME
+++(../common/vars.sh:60) unset XDG_CONFIG_HOME
+++(../common/vars.sh:61) unset XDG_CONFIG_DIRS
+++(../common/vars.sh:62) unset XDG_CACHE_HOME
+++(../common/vars.sh:63) unset GIT_DIR
+++(../common/vars.sh:65) export IMPURE_VAR1=foo
+++(../common/vars.sh:65) IMPURE_VAR1=foo
+++(../common/vars.sh:66) export IMPURE_VAR2=bar
+++(../common/vars.sh:66) IMPURE_VAR2=bar
+++(../common/vars.sh:70) cacheDir=/build/nix-test/local-overlay-store/stale-file-handle/binary-cache
++++(../common/vars.sh:72) uname
+++(../common/vars.sh:72) [[ Linux == Linux ]]
+++(../common/vars.sh:72) [[ -L /proc/self/ns/user ]]
+++(../common/vars.sh:72) unshare --user true
+++(../common/vars.sh:73) _canUseSandbox=1
+++(../common/vars.sh:79) config_nix=/build/source-patched-source/tests/functional/build/config.nix
++(common.sh:2) source ../common/functions.sh
+++(../common/functions.sh:3) set -eu -o pipefail
+++(../common/functions.sh:5) [[ -z 1 ]]
++(common.sh:4) TODO_NixOS
++(/build/source-patched-source/tests/functional/common/functions.sh:148) isTestOnNixOS
++(/build/source-patched-source/tests/functional/common/functions.sh:10) [[ '' == 1 ]]
++(common.sh:27) export LIBMOUNT_FORCE_MOUNT2=always
++(common.sh:27) LIBMOUNT_FORCE_MOUNT2=always
+(stale-file-handle.sh:2) source ../common/init.sh
++(../common/init.sh:4) : /build/nix-test/local-overlay-store/stale-file-handle/etc /build/nix-test/local-overlay-store/stale-file-handle/etc/nix.conf
++(../common/init.sh:6) isTestOnNixOS
++(/build/source-patched-source/tests/functional/common/functions.sh:10) [[ '' == 1 ]]
++(../common/init.sh:29) test -n /build/nix-test/local-overlay-store/stale-file-handle
++(../common/init.sh:31) killDaemon
++(/build/source-patched-source/tests/functional/common/functions.sh:100) isTestOnNixOS
++(/build/source-patched-source/tests/functional/common/functions.sh:10) [[ '' == 1 ]]
++(/build/source-patched-source/tests/functional/common/functions.sh:105) [[ '' == '' ]]
++(/build/source-patched-source/tests/functional/common/functions.sh:106) return
++(../common/init.sh:33) [[ -e /build/nix-test/local-overlay-store/stale-file-handle ]]
++(../common/init.sh:37) mkdir -p /build/nix-test/local-overlay-store/stale-file-handle
++(../common/init.sh:38) mkdir /build/nix-test/local-overlay-store/stale-file-handle/test-home
++(../common/init.sh:40) mkdir /build/nix-test/local-overlay-store/stale-file-handle/store
++(../common/init.sh:41) mkdir /build/nix-test/local-overlay-store/stale-file-handle/var
++(../common/init.sh:42) mkdir -p /build/nix-test/local-overlay-store/stale-file-handle/var/log/nix/drvs
++(../common/init.sh:43) mkdir /build/nix-test/local-overlay-store/stale-file-handle/var/nix
++(../common/init.sh:44) mkdir /build/nix-test/local-overlay-store/stale-file-handle/etc
++(../common/init.sh:46) cat
+++(../common/init.sh:46) whoami
++(../common/init.sh:59) cat
++(../common/init.sh:67) nix-store --init
++(../common/init.sh:69) test -e /build/nix-test/local-overlay-store/stale-file-handle/var/nix/db/db.sqlite
+(stale-file-handle.sh:4) requireEnvironment
+(common.sh:30) requireSandboxSupport
+(/build/source-patched-source/tests/functional/common/functions.sh:162) canUseSandbox
+(/build/source-patched-source/tests/functional/common/functions.sh:158) [[ -n 1 ]]
+(common.sh:31) [[ /nix/store/7mc37jxbh3hlsz63s6pf4qlj05h597ii-busybox-1.37.0/bin/busybox =~ busybox ]]
++(common.sh:32) uname
+(common.sh:32) [[ Linux != Linux ]]
+(common.sh:33) needLocalStore 'The test uses --store always so we would just be bypassing the daemon'
+(/build/source-patched-source/tests/functional/common/functions.sh:225) [[ '' == daemon ]]
+(stale-file-handle.sh:5) setupConfig
+(common.sh:41) addConfig 'require-drop-supplementary-groups = false'
+(common.sh:37) echo 'require-drop-supplementary-groups = false'
+(common.sh:42) addConfig 'build-users-group = '
+(common.sh:37) echo 'build-users-group = '
+(common.sh:43) enableFeatures local-overlay-store
+(/build/source-patched-source/tests/functional/common/functions.sh:236) local features=local-overlay-store
+(/build/source-patched-source/tests/functional/common/functions.sh:237) sed -i 's/experimental-features .*/& local-overlay-store/' /build/nix-test/local-overlay-store/stale-file-handle/etc/nix.conf
+(stale-file-handle.sh:6) execUnshare ./stale-file-handle-inner.sh
+(/build/source-patched-source/tests/functional/common/functions.sh:359) requiresUnprivilegedUserNamespaces
+(/build/source-patched-source/tests/functional/common/functions.sh:353) [[ -f /proc/sys/kernel/apparmor_restrict_unprivileged_userns ]]
+(/build/source-patched-source/tests/functional/common/functions.sh:360) exec unshare --mount --map-root-user /nix/store/v8sa6r6q037ihghxfbwzjj4p59v2x0pv-bash-5.3p9/bin/bash ./stale-file-handle-inner.sh
+ source common.sh
++ source ../common/vars.sh
+++ set -eu -o pipefail
+++ [[ -z '' ]]
+++ COMMON_VARS_SH_SOURCED=1
++++ realpath /build/source-patched-source/tests/functional
+++ _NIX_TEST_SOURCE_DIR=/build/source-patched-source/tests/functional
++++ realpath /build/source-patched-source/tests/functional/build
+++ _NIX_TEST_BUILD_DIR=/build/source-patched-source/tests/functional/build
+++++ dirname ../common/vars.sh
++++ readlink -f ../common
+++ commonDir=/build/source-patched-source/tests/functional/common
+++ source /build/source-patched-source/tests/functional/build/common/subst-vars.sh
++++ [[ -z '' ]]
++++ COMMON_SUBST_VARS_SH_SOURCED=1
++++ bash=/nix/store/v8sa6r6q037ihghxfbwzjj4p59v2x0pv-bash-5.3p9/bin/bash
++++ bindir=/nix/store/yc5il6lj7vlcr1qp9hzqz2rrzp1fhga1-nix-2.31.3+1/bin
++++ coreutils=/nix/store/74sind1d6vf2bfwd7yklg8chsvzqxmmq-coreutils-9.10/bin
++++ dot=
++++ busybox=/nix/store/7mc37jxbh3hlsz63s6pf4qlj05h597ii-busybox-1.37.0/bin/busybox
++++ version=2.31.3+1
++++ system=x86_64-linux
+++ : '/nix/store/yc5il6lj7vlcr1qp9hzqz2rrzp1fhga1-nix-2.31.3+1/bin /nix/store/74sind1d6vf2bfwd7yklg8chsvzqxmmq-coreutils-9.10/bin  /nix/store/v8sa6r6q037ihghxfbwzjj4p59v2x0pv-bash-5.3p9/bin/bash /nix/store/7mc37>
+++ export coreutils dot busybox version system
+++ export PAGER=cat
+++ PAGER=cat
+++ source /build/source-patched-source/tests/functional/common/paths.sh
++++ set -eu -o pipefail
++++ [[ -z '' ]]
++++ COMMON_PATHS_SH_SOURCED=1
++++++ dirname /build/source-patched-source/tests/functional/common/paths.sh
+++++ readlink -f /build/source-patched-source/tests/functional/common
++++ commonDir=/build/source-patched-source/tests/functional/common
++++ source /build/source-patched-source/tests/functional/common/functions.sh
+++++ set -eu -o pipefail
+++++ [[ -z '' ]]
+++++ COMMON_FUNCTIONS_SH_SOURCED=1
+++++ trap onError ERR
++++ source /build/source-patched-source/tests/functional/build/common/subst-vars.sh
+++++ [[ -z 1 ]]
++++ : /nix/store/v8sa6r6q037ihghxfbwzjj4p59v2x0pv-bash-5.3p9/bin/bash /nix/store/yc5il6lj7vlcr1qp9hzqz2rrzp1fhga1-nix-2.31.3+1/bin
++++ isTestOnNixOS
++++ [[ '' == 1 ]]
++++ export SHELL=/nix/store/v8sa6r6q037ihghxfbwzjj4p59v2x0pv-bash-5.3p9/bin/bash
++++ SHELL=/nix/store/v8sa6r6q037ihghxfbwzjj4p59v2x0pv-bash-5.3p9/bin/bash
++++ export PATH=/nix/store/yc5il6lj7vlcr1qp9hzqz2rrzp1fhga1-nix-2.31.3+1/bin:/nix/store/yc5il6lj7vlcr1qp9hzqz2rrzp1fhga1-nix-2.31.3+1/bin:/nix/store/4gs76qly5m4zfxrpindg20p4q4w1nj1z-meson-1.10.1/bin:/nix/store/d>
++++ PATH=/nix/store/yc5il6lj7vlcr1qp9hzqz2rrzp1fhga1-nix-2.31.3+1/bin:/nix/store/yc5il6lj7vlcr1qp9hzqz2rrzp1fhga1-nix-2.31.3+1/bin:/nix/store/4gs76qly5m4zfxrpindg20p4q4w1nj1z-meson-1.10.1/bin:/nix/store/dfcn9xjm>
++++ [[ -n '' ]]
++++ DAEMON_PATH=/nix/store/yc5il6lj7vlcr1qp9hzqz2rrzp1fhga1-nix-2.31.3+1/bin:/nix/store/yc5il6lj7vlcr1qp9hzqz2rrzp1fhga1-nix-2.31.3+1/bin:/nix/store/4gs76qly5m4zfxrpindg20p4q4w1nj1z-meson-1.10.1/bin:/nix/store/d>
++++ [[ -n '' ]]
+++ source /build/source-patched-source/tests/functional/common/test-root.sh
+++++ realpath /build/nix-test
++++ TEST_ROOT=/build/nix-test/local-overlay-store/stale-file-handle
++++ export TEST_ROOT
+++ test_nix_conf_dir=/build/nix-test/local-overlay-store/stale-file-handle/etc
+++ test_nix_conf=/build/nix-test/local-overlay-store/stale-file-handle/etc/nix.conf
+++ export TEST_HOME=/build/nix-test/local-overlay-store/stale-file-handle/test-home
+++ TEST_HOME=/build/nix-test/local-overlay-store/stale-file-handle/test-home
+++ isTestOnNixOS
+++ [[ '' == 1 ]]
+++ export NIX_STORE_DIR
++++ readlink -f /build/nix-test/local-overlay-store/stale-file-handle/store
+++ NIX_STORE_DIR=/build/nix-test/local-overlay-store/stale-file-handle/store
+++ export NIX_LOCALSTATE_DIR=/build/nix-test/local-overlay-store/stale-file-handle/var
+++ NIX_LOCALSTATE_DIR=/build/nix-test/local-overlay-store/stale-file-handle/var
+++ export NIX_LOG_DIR=/build/nix-test/local-overlay-store/stale-file-handle/var/log/nix
+++ NIX_LOG_DIR=/build/nix-test/local-overlay-store/stale-file-handle/var/log/nix
+++ export NIX_STATE_DIR=/build/nix-test/local-overlay-store/stale-file-handle/var/nix
+++ NIX_STATE_DIR=/build/nix-test/local-overlay-store/stale-file-handle/var/nix
+++ export NIX_CONF_DIR=/build/nix-test/local-overlay-store/stale-file-handle/etc
+++ NIX_CONF_DIR=/build/nix-test/local-overlay-store/stale-file-handle/etc
+++ export NIX_DAEMON_SOCKET_PATH=/build/nix-test/local-overlay-store/stale-file-handle/dSocket
+++ NIX_DAEMON_SOCKET_PATH=/build/nix-test/local-overlay-store/stale-file-handle/dSocket
+++ unset NIX_USER_CONF_FILES
+++ export _NIX_TEST_SHARED=/build/nix-test/local-overlay-store/stale-file-handle/shared
+++ _NIX_TEST_SHARED=/build/nix-test/local-overlay-store/stale-file-handle/shared
+++ [[ -n /nix/store ]]
+++ export _NIX_TEST_NO_SANDBOX=1
+++ _NIX_TEST_NO_SANDBOX=1
+++ export _NIX_IN_TEST=/build/nix-test/local-overlay-store/stale-file-handle/shared
+++ _NIX_IN_TEST=/build/nix-test/local-overlay-store/stale-file-handle/shared
+++ export _NIX_TEST_NO_LSOF=1
+++ _NIX_TEST_NO_LSOF=1
+++ export NIX_REMOTE=
+++ NIX_REMOTE=
+++ unset NIX_PATH
+++ export HOME=/build/nix-test/local-overlay-store/stale-file-handle/test-home
+++ HOME=/build/nix-test/local-overlay-store/stale-file-handle/test-home
+++ unset XDG_STATE_HOME
+++ unset XDG_DATA_HOME
+++ unset XDG_CONFIG_HOME
+++ unset XDG_CONFIG_DIRS
+++ unset XDG_CACHE_HOME
+++ unset GIT_DIR
+++ export IMPURE_VAR1=foo
+++ IMPURE_VAR1=foo
+++ export IMPURE_VAR2=bar
+++ IMPURE_VAR2=bar
+++ cacheDir=/build/nix-test/local-overlay-store/stale-file-handle/binary-cache
++++ uname
+++ [[ Linux == Linux ]]
+++ [[ -L /proc/self/ns/user ]]
+++ unshare --user true
+++ _canUseSandbox=1
+++ config_nix=/build/source-patched-source/tests/functional/build/config.nix
++ source ../common/functions.sh
+++ set -eu -o pipefail
+++ [[ -z 1 ]]
++ TODO_NixOS
++ isTestOnNixOS
++ [[ '' == 1 ]]
++ export LIBMOUNT_FORCE_MOUNT2=always
++ LIBMOUNT_FORCE_MOUNT2=always
+ unset NIX_STORE_DIR
+ unset NIX_STATE_DIR
+ setupStoreDirs
+ storeVolume=/build/nix-test/local-overlay-store/stale-file-handle/stores
+ mkdir -p /build/nix-test/local-overlay-store/stale-file-handle/stores
+ mount -t tmpfs tmpfs /build/nix-test/local-overlay-store/stale-file-handle/stores
+ storeA=/build/nix-test/local-overlay-store/stale-file-handle/stores/store-a
+ storeBTop=/build/nix-test/local-overlay-store/stale-file-handle/stores/store-b
+ storeBRoot=/build/nix-test/local-overlay-store/stale-file-handle/stores/merged-store
+ storeB='local-overlay://?root=/build/nix-test/local-overlay-store/stale-file-handle/stores/merged-store&lower-store=/build/nix-test/local-overlay-store/stale-file-handle/stores/store-a&upper-layer=/build/nix-te>
+ mkdir -p /build/nix-test/local-overlay-store/stale-file-handle/stores/store-a/nix/store /build/nix-test/local-overlay-store/stale-file-handle/stores/store-b /build/nix-test/local-overlay-store/stale-file-handle>
+ initLowerStore
+ nix-store --store /build/nix-test/local-overlay-store/stale-file-handle/stores/store-a --add ../dummy
++ nix-instantiate --store /build/nix-test/local-overlay-store/stale-file-handle/stores/store-a ../hermetic.nix --arg withFinalRefs true --arg busybox /nix/store/7mc37jxbh3hlsz63s6pf4qlj05h597ii-busybox-1.37.0/bi>
trace: true
warning: you did not specify '--add-root'; the result might be removed by the garbage collector
+ drvPath=/nix/store/v31fjbndai5aw8h4pd1hk509l2p1jk3y-hermetic.drv
++ nix-store --store /build/nix-test/local-overlay-store/stale-file-handle/stores/store-a --realise /nix/store/v31fjbndai5aw8h4pd1hk509l2p1jk3y-hermetic.drv
these 4 derivations will be built:
  /nix/store/y480k8vhasw0bga74w4l9cvpv3235f2j-hermetic-input-2.drv
  /nix/store/a3hqiz0mr9638rxb3g3ivp540svyw2vm-hermetic-input-3.drv
  /nix/store/wi5il23m9nh236icsc3q70pn9nll7j7j-hermetic-input-1.drv
  /nix/store/v31fjbndai5aw8h4pd1hk509l2p1jk3y-hermetic.drv
building '/nix/store/wi5il23m9nh236icsc3q70pn9nll7j7j-hermetic-input-1.drv'...
hi-input1 seed=1
building '/nix/store/y480k8vhasw0bga74w4l9cvpv3235f2j-hermetic-input-2.drv'...
hi
building '/nix/store/a3hqiz0mr9638rxb3g3ivp540svyw2vm-hermetic-input-3.drv'...
hi-input3
building '/nix/store/v31fjbndai5aw8h4pd1hk509l2p1jk3y-hermetic.drv'...
warning: you did not specify '--add-root'; the result might be removed by the garbage collector
+ pathInLowerStore=/nix/store/yj3wmlv7dq38v96qd1x5r4jx68l97r5m-hermetic
+ mountOverlayfs
+ mount -t overlay overlay -o lowerdir=/build/nix-test/local-overlay-store/stale-file-handle/stores/store-a/nix/store -o upperdir=/build/nix-test/local-overlay-store/stale-file-handle/stores/store-b -o workdir=/b>
+ trap cleanupOverlay EXIT
+ grepQuiet 'Stale file handle'
+ expectStderr 1 triggerStaleFileHandle
+ checkGrepArgs 'Stale file handle'
+ local arg
+ for arg in "$@"
+ [[ Stale file handle != Stale file handle ]]
+ command grep 'Stale file handle'
+ local expected res
+ expected=1
+ shift
+ triggerStaleFileHandle
+ res=1
+ [[ 1 -ne 1 ]]
+ return 0
++ onError
++ set +x
./stale-file-handle-inner.sh: test failed at:
  main in ./stale-file-handle-inner.sh:40


[188-201/201] 🌘 local-overlay-store - nix-functional-tests:delete-refs                              0s^M188/201 local-overlay-store - nix-functional-tests:delete-refs                       OK              0.81s
[189-201/201] 🌑 git-hashing - nix-functional-tests:fixed                                            0s^M189/201 flakes - nix-functional-tests:non-flake-inputs                               OK              1.54s
[190-201/201] 🌒 git-hashing - nix-functional-tests:fixed                                            1s^M[190-201/201] 🌓 flakes - nix-functional-tests:mercurial                                             2s^M19>
[191-201/201] 🌔 flakes - nix-functional-tests:mercurial                                             3s^M191/201 ca - nix-functional-tests:nix-copy                                           OK              4.10s
[192-201/201] 🌕 flakes - nix-functional-tests:mercurial                                             3s^M192/201 main - nix-functional-tests:help                                             SKIP            4.71s >
[193-201/201] 🌖 flakes - nix-functional-tests:mercurial                                             3s^M193/201 ca - nix-functional-tests:signatures                                         OK              3.99s
[194-201/201] 🌗 flakes - nix-functional-tests:mercurial                                             3s^M194/201 main - nix-functional-tests:lang                                             OK              8.71s
[195-201/201] 🌘 flakes - nix-functional-tests:mercurial                                             3s^M[195-201/201] 🌑 flakes - nix-functional-tests:flakes                                                4s^M19>
[196-201/201] 🌒 ca - nix-functional-tests:concurrent-builds                                         5s^M[196-201/201] 🌓 main - nix-functional-tests:binary-cache-build-remote                               8s^M19>
[197-201/201] 🌔 main - nix-functional-tests:binary-cache-build-remote                               8s^M197/201 main - nix-functional-tests:fetchMercurial                                   OK             10.57s
[198-201/201] 🌕 main - nix-functional-tests:binary-cache-build-remote                               8s^M198/201 git-hashing - nix-functional-tests:fixed                                     OK              4.25s
[199-201/201] 🌖 main - nix-functional-tests:binary-cache-build-remote                               8s^M[199-201/201] 🌗 flakes - nix-functional-tests:mercurial                                             5s^M19>
[200-201/201] 🌘 ca - nix-functional-tests:concurrent-builds                                         7s^M[200-201/201] 🌑 main - nix-functional-tests:binary-cache-build-remote                              10s^M[2>
[201/201] 🌓 ca - nix-functional-tests:concurrent-builds                                             9s^M[201/201] 🌔 ca - nix-functional-tests:concurrent-builds                                            10s^M[2>

Summary of Failures:

187/201 local-overlay-store - nix-functional-tests:stale-file-handle        FAIL            0.69s   exit status 1

Ok:                193 
Fail:              1   
Skipped:           7   

Full log written to /build/source-patched-source/tests/functional/build/meson-logs/testlog.txt
```
