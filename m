From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] betterbird: init at 140.11.0esr-bb23
Date: Mon, 08 Jun 2026 00:48:39 +0000
Message-ID: <528210.c4644639055@nixpkgs.nixlore.dev>
In-Reply-To: <528210@nixpkgs.nixlore.dev>
References: <528210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528210#issuecomment-4644639055
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 528210`
Commit: `64438b57119d6895698b2bbf5f7d0479c3f26de8`

---
### `aarch64-darwin`

  :x: 10 packages failed to build:

- betterbird-unwrapped
- eyewitness
- firefox-beta-unwrapped
- firefox-devedition-unwrapped
- firefox-esr-unwrapped (firefox-esr-140-unwrapped)
- firefox-unwrapped
- librewolf-unwrapped
- thunderbird-140-unwrapped (thunderbird-esr-unwrapped, thunderbirdPackages.thunderbird-140, thunderbirdPackages.thunderbird-esr)
- thunderbird-unwrapped (thunderbird-latest-unwrapped, thunderbirdPackages.thunderbird, thunderbirdPackages.thunderbird-latest)
- zotero

---

Error logs: `aarch64-darwin`

betterbird-unwrapped
<pre>done
NO_PKG_FILES=&quot;core bsdecho js js-config jscpucfg nsinstall viewer TestGtkEmbed elf-dynstr-gc mangle* maptsv* mfc* msdump* msmap* nm2tsv* nsinstall* res/samples res/throbber shlibsign* certutil* pk12util* BadCertAndPinningServer* DelegatedCredentialsServer* EncryptedClientHelloServer* FaultyServer* OCSPStaplingServer* SanctionsTestServer* GenerateOCSPResponse* chrome/chrome.rdf chrome/app-chrome.manifest chrome/overlayinfo components/compreg.dat components/xpti.dat content_unit_tests necko_unit_tests *.dSYM &quot; \
/nix/var/nix/builds/nix-6365-1304703482/mozbuild/srcdirs/mozillaDir-c97da5790e09/_virtualenvs/build/bin/python /nix/var/nix/builds/nix-6365-1304703482/mozillaDir/toolkit/mozapps/installer/packager.py -DPKG_LOCALE_MANIFEST=/nix/var/nix/builds/nix-6365-1304703482/mozillaDir/objdir/comm/mail/installer/locale-manifest.in -DMOZ_APP_NAME=thunderbird -DPREF_DIR=defaults/pref -DMOZ_APP_DISPLAYNAME=&quot;Betterbird&quot; -DJAREXT= -DMOZ_CHILD_PROCESS_NAME=plugin-container -DMOZ_EME_PROCESS_NAME=&quot;media-plugin-helper&quot; -DMOZ_SHARED_MOZGLUE=1 -DMOZ_BACKGROUNDTASKS=1 -DMOZ_PREF_EXTENSIONS=1 -DDLL_PREFIX=lib -DDLL_SUFFIX=.dylib -DBIN_SUFFIX= -DDIR_MACOS=Contents/MacOS/ -DDIR_RESOURCES=Contents/Resources/ -DMOZ_FOLD_LIBS=1 -DAPPNAME=&#x27;Betterbird.app&#x27; -DBINPATH=&#x27;Betterbird.app/Contents/MacOS&#x27; -DRESPATH=&#x27;Betterbird.app/Contents/Resources&#x27; -DLPROJ_ROOT=en -DENABLE_WEBDRIVER=1 -DACCESSIBILITY=1 -DBROWSER_CHROME_URL=chrome://messenger/content/extensionPopup.xhtml -DBROWSER_CHROME_URL_QUOTED=&#x27;&quot;chrome://messenger/content/extensionPopup.xhtml&quot;&#x27; -DBUILD_CTYPES=1 -DCROSS_COMPILE=&#x27;&#x27; -DENABLE_SHARED_MEMORY=1 -DENABLE_SYSTEM_EXTENSION_DIRS=1 -DENABLE_WASM_JSPI=1 -DENABLE_WASM_JS_STRING_BUILTINS=1 -DENABLE_WASM_MEMORY64=1 -DENABLE_WASM_MOZ_INTGEMM=1 -DENABLE_WASM_MULTI_MEMORY=1 -DENABLE_WASM_SIMD=1 -DENABLE_WEBDRIVER=1 -DFMT_API=MFBT_API -DFMT_ENFORCE_COMPILE_STRING=1 -DFMT_USE_EXCEPTIONS=0 -DFMT_USE_LOCALE=0 -DFMT_USE_WRITE_CONSOLE=1 -DFORCE_PR_LOG=1 -DHAVE_64BIT_BUILD=1 -DHAVE_ALLOCA_H=1 -DHAVE_ARC4RANDOM=1 -DHAVE_ARC4RANDOM_BUF=1 -DHAVE_CLOCK_MONOTONIC=1 -DHAVE_DECL_INFINITY=1 -DHAVE_DECL_ISINF=1 -DHAVE_DECL_ISNAN=1 -DHAVE_DECL_NAN=1 -DHAVE_DLADDR=1 -DHAVE_FCNTL_H=1 -DHAVE_FTS_H=1 -DHAVE_GETC_UNLOCKED=1 -DHAVE_GETOPT_H=1 -DHAVE_GETPAGESIZE=1 -DHAVE_GMTIME_R=1 -DHAVE_INTTYPES_H=1 -DHAVE_LIMITS_H=1 -DHAVE_LOCALECONV=1 -DHAVE_LOCALE_H=1 -DHAVE_LOCALTIME_R=1 -DHAVE_LSTAT64=1 -DHAVE_LUTIMES=1 -DHAVE_MALLOC_MALLOC_H=1 -DHAVE_MEMORY_H=1 -DHAVE_MKDTEMP=1 -DHAVE_MKSTEMP=1 -DHAVE_MOVEMAIL=1 -DHAVE_NETINET_IN_H=1 -DHAVE_NL_TYPES_H=1 -DHAVE_OPEN=1 -DHAVE_POSIX_MEMALIGN=1 -DHAVE_PTHREAD_GETNAME_NP=1 -DHAVE_PTHREAD_H=1 -DHAVE_REALLOC=1 -DHAVE_REALPATH=1 -DHAVE_SA_LEN=1 -DHAVE_SCONN_LEN=1 -DHAVE_SETLOCALE=1 -DHAVE_SETPRIORITY=1 -DHAVE_SIN6_LEN=1 -DHAVE_SIN_LEN=1 -DHAVE_SNPRINTF=1 -DHAVE_STAT64=1 -DHAVE_STATFS=1 -DHAVE_STATFS64=1 -DHAVE_STATVFS=1 -DHAVE_STDARG_H=1 -DHAVE_STDINT_H=1 -DHAVE_STDLIB_H=1 -DHAVE_STRCASECMP=1 -DHAVE_STRDUP=1 -DHAVE_STRERROR=1 -DHAVE_STRINGS_H=1 -DHAVE_STRING_H=1 -DHAVE_STRNCASECMP=1 -DHAVE_STRNDUP=1 -DHAVE_SYSCALL=1 -DHAVE_SYSIOCCOM_H=1 -DHAVE_SYS_CDEFS_H=1 -DHAVE_SYS_IOCCOM_H=1 -DHAVE_SYS_MOUNT_H=1 -DHAVE_SYS_PARAM_H=1 -DHAVE_SYS_QUEUE_H=1 -DHAVE_SYS_RESOURCE_H=1 -DHAVE_SYS_STATVFS_H=1 -DHAVE_SYS_STAT_H=1 -DHAVE_SYS_TYPES_H=1 -DHAVE_SYS_WAIT_H=1 -DHAVE_THREAD_TLS_KEYWORD=1 -DHAVE_TM_ZONE_TM_GMTOFF=1 -DHAVE_UNISTD_H=1 -DHAVE_UNWIND_H=1 -DHAVE_USELOCALE=1 -DHAVE_VASPRINTF=1 -DHAVE_VISIBILITY_ATTRIBUTE=1 -DHAVE_VISIBILITY_HIDDEN_ATTRIBUTE=1 -DHAVE_VPRINTF=1 -DHAVE_VSNPRINTF=1 -DHAVE_XLOCALE_H=1 -DHAVE__UNWIND_BACKTRACE=1 -DJSON_USE_EXCEPTION=0 -DJS_64BIT=1 -DJS_CODEGEN_ARM64=1 -DJS_DEFAULT_JITREPORT_GRANULARITY=3 -DJS_HAS_CTYPES=1 -DJS_HAS_INTL_API=1 -DJS_PUNBOX64=1 -DJS_USE_APPLE_FAST_WX=1 -DMALLOC_H=&#x27;&lt;malloc/malloc.h&gt;&#x27; -DMALLOC_USABLE_SIZE_CONST_PTR=const -DMOZILLA_OFFICIAL=1 -DMOZILLA_UAVERSION=&#x27;&quot;140.0&quot;&#x27; -DMOZILLA_VERSION=&#x27;&quot;140.11.0&quot;&#x27; -DMOZJS_MAJOR_VERSION=140 -DMOZJS_MINOR_VERSION=11 -DMOZ_APPLEMEDIA=1 -DMOZ_APP_UA_VERSION=&#x27;&quot;140.11.0&quot;&#x27; -DMOZ_AUTH_EXTENSION=1 -DMOZ_AV1=1 -DMOZ_BACKGROUNDTASKS=1 -DMOZ_BLOCK_PROFILE_DOWNGRADE=1 -DMOZ_BUILD_APP=comm/mail -DMOZ_DATA_REPORTING=1 -DMOZ_DAV1D_ASM=1 -DMOZ_DEDICATED_PROFILES=1 -DMOZ_DLL_PREFIX=&#x27;&quot;lib&quot;&#x27; -DMOZ_DLL_SUFFIX=&#x27;&quot;.dylib&quot;&#x27; -DMOZ_FFMPEG=1 -DMOZ_GECKO_PROFILER=1 -DMOZ_HAS_REMOTE=1 -DMOZ_ICU4X=1 -DMOZ_LOGGING=1 -DMOZ_LTO=1 -DMOZ_MACBUNDLE_ID=org.nixos.betterbird -DMOZ_MEMORY=1 -DMOZ_PLACES=1 -DMOZ_PROFILER_MEMORY=1 -DMOZ_PROXY_DIRECT_FAILOVER=1 -DMOZ_REAL_TIME_TRACING=1 -DMOZ_SAMPLE_TYPE_FLOAT32=1 -DMOZ_SANDBOX=1 -DMOZ_SELECTABLE_PROFILES=1 -DMOZ_STATIC_JS=1 -DMOZ_TELEMETRY_REPORTING=1 -DMOZ_THUNDERBIRD=1 -DMOZ_THUNDERBIRD_RUST=1 -DMOZ_TREE_PIXMAN=1 -DMOZ_UPDATE_CHANNEL=default -DMOZ_USER_DIR=&#x27;&quot;Mozilla&quot;&#x27; -DMOZ_VERIFY_MAR_SIGNATURE=1 -DMOZ_WEBSPEECH=1 -DMOZ_WEBSPEECH_TEST_BACKEND=1 -DMOZ_WIDGET_COCOA=1 -DMZLA_LIBRNP=1 -DNO_NSPR_10_SUPPORT=1 -DNS_PRINTING=1 -DNS_PRINT_PREVIEW=1 -DRELEASE_OR_BETA=1 -DSTATIC_JS_API=1 -DSTDC_HEADERS=1 -DTARGET_XPCOM_ABI=&#x27;&quot;aarch64-gcc3&quot;&#x27; -DU_STATIC_IMPLEMENTATION=1 -DU_USING_ICU_NAMESPACE=0 -DWASM_HAS_HEAPREG=1 -DXP_DARWIN=1 -DXP_MACOSX=1 -DXP_UNIX=1 -DAB_CD=en-US \
	--format omni \
	--removals /nix/var/nix/builds/nix-6365-1304703482/mozillaDir/comm/mail/installer/removed-files.in \
	 \
	--ignore-broken-symlinks \
	--minify \
	 \
	 \
	--compress none \
	/nix/var/nix/builds/nix-6365-1304703482/mozillaDir/comm/mail/installer/package-manifest.in &#x27;../../../dist&#x27; &#x27;../../../dist&#x27;/betterbird \
	--non-resource defaults/messenger/mailViews.dat
Generating XPT artifacts archive (betterbird-140.11.0.en-US.mac.xpt_artifacts.zip)
/nix/var/nix/builds/nix-6365-1304703482/mozbuild/srcdirs/mozillaDir-c97da5790e09/_virtualenvs/build/bin/python -m mozbuild.action.zip -C /nix/var/nix/builds/nix-6365-1304703482/mozillaDir/objdir/config/makefiles/xpidl &#x27;/nix/var/nix/builds/nix-6365-1304703482/mozillaDir/objdir/dist/betterbird-140.11.0.en-US.mac.xpt_artifacts.zip&#x27; &#x27;*.xpt&#x27;
Generating update-related macOS framework artifacts archive (betterbird-140.11.0.en-US.mac.update_framework_artifacts.zip)
/nix/var/nix/builds/nix-6365-1304703482/mozbuild/srcdirs/mozillaDir-c97da5790e09/_virtualenvs/build/bin/python -m mozbuild.action.zip -C &#x27;/nix/var/nix/builds/nix-6365-1304703482/mozillaDir/objdir/dist/update_framework_artifacts&#x27; &#x27;/nix/var/nix/builds/nix-6365-1304703482/mozillaDir/objdir/dist/betterbird-140.11.0.en-US.mac.update_framework_artifacts.zip&#x27; &#x27;*.framework&#x27;
make[1]: Leaving directory &#x27;/nix/var/nix/builds/nix-6365-1304703482/mozillaDir/objdir/comm/mail/installer&#x27;
cp: missing destination file operand after &#x27;/nix/store/9y5lg0hj17qsylyai5r36vzwa792dxz7-betterbird-unwrapped-140.11.0esr-bb23/Applications/Betterbird.app&#x27;
Try &#x27;cp --help&#x27; for more information.</pre>

firefox-beta-unwrapped
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/s7mlj7rir4hwkp63yw41nchar8jcka7m-firefox-151.0b9.source.tar.xz
/nix/store/57hlqxkb85vs65gpcl4b50g1j4l71s4m-stdenv-darwin/setup: line 1286: 86372 Killed: 9                  XZ_OPT=&quot;--threads=$NIX_BUILD_CORES&quot; xz -d &lt; &quot;$fn&quot;
tar: This does not look like a tar archive
tar: Exiting with failure status due to previous errors
do not know how to unpack source archive /nix/store/s7mlj7rir4hwkp63yw41nchar8jcka7m-firefox-151.0b9.source.tar.xz</pre>

firefox-devedition-unwrapped
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/vn08hafzlmsm57f125ra4y21la2s16ka-firefox-152.0b1.source.tar.xz
/nix/store/57hlqxkb85vs65gpcl4b50g1j4l71s4m-stdenv-darwin/setup: line 1286: 86387 Killed: 9                  XZ_OPT=&quot;--threads=$NIX_BUILD_CORES&quot; xz -d &lt; &quot;$fn&quot;
tar: This does not look like a tar archive
tar: Exiting with failure status due to previous errors
do not know how to unpack source archive /nix/store/vn08hafzlmsm57f125ra4y21la2s16ka-firefox-152.0b1.source.tar.xz</pre>

firefox-esr-unwrapped
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/glm2k8r9yva4n1pbqrigak9yb52x3d7q-firefox-140.11.0esr.source.tar.xz
/nix/store/57hlqxkb85vs65gpcl4b50g1j4l71s4m-stdenv-darwin/setup: line 1286: 86402 Killed: 9                  XZ_OPT=&quot;--threads=$NIX_BUILD_CORES&quot; xz -d &lt; &quot;$fn&quot;
tar: This does not look like a tar archive
tar: Exiting with failure status due to previous errors
do not know how to unpack source archive /nix/store/glm2k8r9yva4n1pbqrigak9yb52x3d7q-firefox-140.11.0esr.source.tar.xz</pre>

firefox-unwrapped
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/782pcb7dhf91ypx3jrczg423kvba2qml-firefox-151.0.3.source.tar.xz
/nix/store/57hlqxkb85vs65gpcl4b50g1j4l71s4m-stdenv-darwin/setup: line 1286: 86416 Killed: 9                  XZ_OPT=&quot;--threads=$NIX_BUILD_CORES&quot; xz -d &lt; &quot;$fn&quot;
tar: This does not look like a tar archive
tar: Exiting with failure status due to previous errors
do not know how to unpack source archive /nix/store/782pcb7dhf91ypx3jrczg423kvba2qml-firefox-151.0.3.source.tar.xz</pre>

librewolf-unwrapped
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/cs1vl4xyszvcm5wchirv20zw8wbps7vr-firefox-151.0.2.source.tar.xz
/nix/store/57hlqxkb85vs65gpcl4b50g1j4l71s4m-stdenv-darwin/setup: line 1286: 86458 Killed: 9                  XZ_OPT=&quot;--threads=$NIX_BUILD_CORES&quot; xz -d &lt; &quot;$fn&quot;
tar: This does not look like a tar archive
tar: Exiting with failure status due to previous errors
do not know how to unpack source archive /nix/store/cs1vl4xyszvcm5wchirv20zw8wbps7vr-firefox-151.0.2.source.tar.xz</pre>

thunderbird-140-unwrapped
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/fvrxzvrfz3fbghb62svgqd3988220a13-thunderbird-140.11.1esr.source.tar.xz
/nix/store/57hlqxkb85vs65gpcl4b50g1j4l71s4m-stdenv-darwin/setup: line 1286: 86472 Killed: 9                  XZ_OPT=&quot;--threads=$NIX_BUILD_CORES&quot; xz -d &lt; &quot;$fn&quot;
tar: This does not look like a tar archive
tar: Exiting with failure status due to previous errors
do not know how to unpack source archive /nix/store/fvrxzvrfz3fbghb62svgqd3988220a13-thunderbird-140.11.1esr.source.tar.xz</pre>

thunderbird-unwrapped
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/jdc3cak9qbmp4k7cq96jhyyibbiffmc9-thunderbird-151.0.1.source.tar.xz
/nix/store/57hlqxkb85vs65gpcl4b50g1j4l71s4m-stdenv-darwin/setup: line 1286: 86486 Killed: 9                  XZ_OPT=&quot;--threads=$NIX_BUILD_CORES&quot; xz -d &lt; &quot;$fn&quot;
tar: This does not look like a tar archive
tar: Exiting with failure status due to previous errors
do not know how to unpack source archive /nix/store/jdc3cak9qbmp4k7cq96jhyyibbiffmc9-thunderbird-151.0.1.source.tar.xz</pre>
