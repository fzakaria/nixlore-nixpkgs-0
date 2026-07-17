From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpv: sandbox profile no longer required on darwin
Date: Fri, 17 Jul 2026 21:13:32 +0000
Message-ID: <540844.c5007529070@nixpkgs.nixlore.dev>
In-Reply-To: <540844@nixpkgs.nixlore.dev>
References: <540844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540844#issuecomment-5007529070
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 540844`
Commit: `c839a2fcf97b5815f3111805fbd567f627ce999c`

---
### `aarch64-darwin`

  :x: 12 packages failed to build:

- anilibria-winmaclinux
- anki
- flet-client-flutter
- hydrus
- jellyfin-desktop
- ki
- mnemosyne
- previewqt
- python313Packages.mpv
- python314Packages.mpv
- supersonic
- switchfin

  :white_check_mark: 32 packages built:

- ani-cli
- bilibili-tui
- cplay-ng
- curseradio
- dmlive
- dra-cla
- feishin
- ff2mpv
- ff2mpv-go
- gonic
- gophertube
- gtk-pipe-viewer
- invidtui
- jellyfin-tui
- jellytui
- mov-cli
- mpv
- mpv-unwrapped
- ostui
- pipe-viewer
- python313Packages.anki-audio
- python314Packages.anki-audio
- radio-cli
- radioboat
- somafm-cli
- subtitleedit
- termusic
- tomato-c
- wtwitch
- youtube-tui
- ytfzf
- ytui-music

---

Error logs: `aarch64-darwin`

anilibria-winmaclinux
<pre>-- Performing Test HAVE_STDATOMIC
-- Performing Test HAVE_STDATOMIC - Success
-- Found WrapAtomic: TRUE
-- Found OpenGL: /nix/store/mxzgf8zlr2mbxrqp1ami2ixqsqpskv0w-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/OpenGL.framework
-- Found WrapOpenGL: TRUE
-- Found WrapVulkanHeaders: /nix/store/yqrii9gagc6pjgjvnwnix9vmvxvzbl48-vulkan-headers-1.4.350.0/include
-- Found PkgConfig: /nix/store/jfhifinf2gsh3a6pj8p5vaqbjdbrqsm4-pkg-config-wrapper-0.29.2/bin/pkg-config (found version &quot;0.29.2&quot;)
-- Checking for module &#x27;mpv&#x27;
--   No package &#x27;mpv&#x27; found
CMake Error at /nix/store/b92h2wiy5x4cnbhdsk03p5yb3dl7rz4c-cmake-4.1.2/share/cmake-4.1/Modules/FindPkgConfig.cmake:639 (message):
  The following required packages were not found:

   - mpv

Call Stack (most recent call first):
  /nix/store/b92h2wiy5x4cnbhdsk03p5yb3dl7rz4c-cmake-4.1.2/share/cmake-4.1/Modules/FindPkgConfig.cmake:867 (_pkg_check_modules_internal)
  CMakeLists.txt:447 (pkg_check_modules)

-- Configuring incomplete, errors occurred!</pre>

flet-client-flutter
<pre>[  +96 ms] Exit code 1 from: /usr/bin/arch -arm64 xcrun xcodebuild -version
[        ] error: tool &#x27;xcodebuild&#x27; not found
[        ] Xcode not found. Run &#x27;flutter doctor&#x27; for more information.
[        ] executing: /usr/bin/arch -arm64 xcrun xcodebuild -version
[  +23 ms] Exit code 1 from: /usr/bin/arch -arm64 xcrun xcodebuild -version
[        ] error: tool &#x27;xcodebuild&#x27; not found
[ +110 ms] executing: sw_vers -productName
[  +45 ms] A crash report has been written to /nix/var/nix/builds/nix-52032-4003689178/source/client/flutter_01.log
[        ] This crash may already be reported. Check GitHub for similar crashes.
[        ] https://github.com/flutter/flutter/issues?q=is%3Aissue+ProcessException%3A+Failed+to+find+%22sw_vers%22+in+the+search+path.%0A++Command%3A+sw_vers+

[        ] To report your crash to the Flutter team, first read the guide to filing a bug.
[        ] https://flutter.dev/to/report-bugs

[        ] Create a new GitHub issue by pasting this link into your browser and completing the issue template. Thank you!
[  +59 ms] https://github.com/flutter/flutter/issues/new?title=%5Btool_crash%5D+ProcessException%3A+Failed+to+find+%22sw_vers%22+in+the+search+path.+Command%3A+sw_vers%2C+OS+error+code%3A+0&amp;body=%23%23+Command%0A%60%60%60sh%0Aflutter+build+linux+-v+--split-debug-info%3D%2Fnix%2Fstore%2F1i7xd6y0c68zr2248r5ally65ma78f9y-flet-client-flutter-0.80.0-debug+--release%0A%60%60%60%0A%0A%23%23+Steps+to+Reproduce%0A1.+...%0A2.+...%0A3.+...%0A%0A%23%23+Logs%0AProcessException%3A+Failed+to+find+%22sw_vers%22+in+the+search+path.+Command%3A+sw_vers%2C+OS+error+code%3A+0%0A%60%60%60console%0A%230++++++LocalProcessManager.runSync+%28package%3Aprocess%2Fsrc%2Finterface%2Flocal_process_manager.dart%3A118%3A7%29%0A%231++++++ErrorHandlingProcessManager.runSync.%3Canonymous+closure%3E+%28package%3Aflutter_tools%2Fsrc%2Fbase%2Ferror_handling_io.dart%3A680%3A26%29%0A%232++++++_runSync+%28package%3Aflutter_tools%2Fsrc%2Fbase%2Ferror_handling_io.dart%3A552%3A14%29%0A%233++++++ErrorHandlingProcessManager.runSync+%28package%3Aflutter_tools%2Fsrc%2Fbase%2Ferror_handling_io.dart%3A678%3A12%29%0A%234++++++_DefaultProcessUtils.runSync+%28package%3Aflutter_tools%2Fsrc%2Fbase%2Fprocess.dart%3A484%3A51%29%0A%235++++++_MacOSUtils.name+%28package%3Aflutter_tools%2Fsrc%2Fbase%2Fos.dart%3A379%3A23%29%0A%236++++++_DefaultUsage.initialize+%28package%3Aflutter_tools%2Fsrc%2Freporting%2Fusage.dart%3A186%3A93%29%0A%237++++++new+Usage+%28package%3Aflutter_tools%2Fsrc%2Freporting%2Fusage.dart%3A20%3A23%29%0A%238++++++runInContext.%3Canonymous+closure%3E+%28package%3Aflutter_tools%2Fsrc%2Fcontext_runner.dart%3A315%3A20%29%0A%239++++++AppContext._generateIfNecessary.%3Canonymous+closure%3E+%28package%3Aflutter_tools%2Fsrc%2Fbase%2Fcontext.dart%3A108%3A42%29%0A%2310+++++_LinkedHashMapMixin.putIfAbsent+%28dart%3A_compact_hash%3A675%3A23%29%0A%2311+++++AppContext._generateIfNecessary+%28package%3Aflutter_tools%2Fsrc%2Fbase%2Fcontext.dart%3A95%3A20%29%0A%2312+++++AppContext.get+%28package%3Aflutter_tools%2Fsrc%2Fbase%2Fcontext.dart%3A125%3A32%29%0A%2313+++++AppContext.get+%28package%3Aflutter_tools%2Fsrc%2Fbase%2Fcontext.dart%3A123%3A23%29%0A%2314+++++AppContext.get+%28package%3Aflutter_tools%2Fsrc%2Fbase%2Fcontext.dart%3A123%3A23%29%0A%2315+++++flutterUsage+%28package%3Aflutter_tools%2Fsrc%2Fglobals.dart%3A76%3A35%29%0A%2316+++++new+CommandResultEvent+%28package%3Aflutter_tools%2Fsrc%2Freporting%2Fevents.dart%3A181%3A35%29%0A%2317+++++FlutterCommand._sendPostUsage+%28package%3Aflutter_tools%2Fsrc%2Frunner%2Fflutter_command.dart%3A1786%3A5%29%0A%2318+++++FlutterCommand.run.%3Canonymous+closure%3E+%28package%3Aflutter_tools%2Fsrc%2Frunner%2Fflutter_command.dart%3A1569%3A13%29%0A%3Casynchronous+suspension%3E%0A%2319+++++AppContext.run.%3Canonymous+closure%3E+%28package%3Aflutter_tools%2Fsrc%2Fbase%2Fcontext.dart%3A154%3A19%29%0A%3Casynchronous+suspension%3E%0A%2320+++++CommandRunner.runCommand+%28package%3Aargs%2Fcommand_runner.dart%3A212%3A13%29%0A%3Casynchronous+suspension%3E%0A%2321+++++FlutterCommandRunner.runCommand.%3Canonymous+closure%3E+%28package%3Aflutter_tools%2Fsrc%2Frunner%2Fflutter_command_runner.dart%3A482%3A9%29%0A%60%60%60%0A%60%60%60console%0A%1B%5B31m%5B%E2%98%A0%5D%1B%5B39m+Flutter+%28the+doctor+check+crashed%29%0A++++%1B%5B31m%E2%9C%97%1B%5B39m+Due+to+an+error%2C+the+doctor+check+did+not+complete.+If+the+error+message+below+is+not+helpful%2C+please+let+us+know+about+this+issue+at+https%3A%2F%2Fgithub.com%2Fflutter%2Fflutter%2Fissues.%0A++++%1B%5B31m%E2%9C%97%1B%5B39m+ProcessException%3A+Failed+to+find+%22sw_vers%22+in+the+search+path.%0A++++++++Command%3A+sw_vers+%0A++++%1B%5B32m%E2%80%A2%1B%5B39m+%230++++++LocalProcessManager.runSync+%28package%3Aprocess%2Fsrc%2Finterface%2Flocal_process_manager.dart%3A118%3A7%29%0A++++++%231++++++ErrorHandlingProcessManager.runSync.%3Canonymous+closure%3E+%28package%3Aflutter_tools%2Fsrc%2Fbase%2Ferror_handling_io.dart%3A680%3A26%29%0A++++++%232++++++_runSync+%28package%3Aflutter_tools%2Fsrc%2Fbase%2Ferror_handling_io.dart%3A552%3A14%29%0A++++++%233++++++ErrorHandlingProcessManager.runSync+%28package%3Aflutter_tools%2Fsrc%2Fbase%2Ferror_handling_io.dart%3A678%3A12%29%0A++++++%234++++++_DefaultProcessUtils.runSync+%28package%3Aflutter_tools%2Fsrc%2Fbase%2Fprocess.dart%3A484%3A51%29%0A++++++%235++++++_MacOSUtils.name+%28package%3Aflutter_tools%2Fsrc%2Fbase%2Fos.dart%3A379%3A23%29%0A++++++%236++++++FlutterValidator.validateImpl+%28package%3Aflutter_tools%2Fsrc%2Fdoctor.dart%3A617%3A31%29%0A++++++%237++++++DoctorValidator.validate+%28package%3Aflutter_tools%2Fsrc%2Fdoctor_validator.dart%3A58%3A43%29%0A++++++%238++++++Doctor.startValidatorTasks.%3Canonymous+closure%3E+%28package%3Aflutter_tools%2Fsrc%2Fdoctor.dart%3A202%3A72%29%0A++++++%239++++++asyncGuard.%3Canonymous+closure%3E+%28package%3Aflutter_tools%2Fsrc%2Fbase%2Fasync_guard.dart%3A108%3A32%29%0A++++++%2310+++++_rootRun+%28dart%3Aasync%2Fzone.dart%3A1525%3A13%29%0A++++++%2311+++++_CustomZone.run+%28dart%3Aasync%2Fzone.dart%3A1422%3A19%29%0A++++++%2312+++++_runZoned+%28dart%3Aasync%2Fzone.dart%3A2034%3A6%29%0A++++++%2313+++++runZonedGuarded+%28dart%3Aasync%2Fzone.dart%3A2020%3A12%29%0A++++++%2314+++++asyncGuard+%28package%3Aflutter_tools%2Fsrc%2Fbase%2Fasync_guard.dart%3A106%3A3%29%0A++++++%2315+++++Doctor.startValidatorTasks+%28package%3Aflutter_tools%2Fsrc%2Fdoctor.dart%3A192%3A9%29%0A++++++%2316+++++DoctorText._validatorTasks+%28package%3Aflutter_tools%2Fsrc%2Fdoctor.dart%3A798%3A60%29%0A++++++%2317+++++DoctorText._validatorTasks+%28package%3Aflutter_tools%2Fsrc%2Fdoctor.dart%29%0A++++++%2318+++++DoctorText._runDiagnosis+%28package%3Aflutter_tools%2Fsrc%2Fdoctor.dart%3A803%3A32%29%0A++++++%2319+++++DoctorText.text+%28package%3Aflutter_tools%2Fsrc%2Fdoctor.dart%3A794%3A36%29%0A++++++%2320+++++DoctorText.text+%28package%3Aflutter_tools%2Fsrc%2Fdoctor.dart%29%0A++++++%2321+++++_createLocalCrashReport+%28package%3Aflutter_tools%2Frunner.dart%3A326%3A51%29%0A++++++%2322+++++_handleToolErrorImpl+%28package%3Aflutter_tools%2Frunner.dart%3A287%3A31%29%0A++++++%3Casynchronous+suspension%3E%0A++++++%2323+++++AppContext.run.%3Canonymous+closure%3E+%28package%3Aflutter_tools%2Fsrc%2Fbase%2Fcontext.dart%3A154%3A19%29%0A++++++%3Casynchronous+suspension%3E%0A++++++%2324+++++main+%28package%3Aflutter_tools%2Fexecutable.dart%3A103%3A3%29%0A++++++%3Casynchronous+suspension%3E%0A%0A%0A%1B%5B31m%5B%E2%9C%97%5D%1B%5B39m+Android+toolchain+-+develop+for+Android+devices+%5B294ms%5D%0A++++%1B%5B31m%E2%9C%97%1B%5B39m+Unable+to+locate+Android+SDK.%0A++++++Install+Android+Studio+from%3A+https%3A%2F%2Fdeveloper.android.com%2Fstudio%2Findex.html%0A++++++On+first+launch+it+will+assist+you+in+installing+the+Android+SDK+components.%0A++++++%28or+visit+https%3A%2F%2Fflutter.dev%2Fto%2Fmacos-android-setup+for+detailed+instructions%29.%0A++++++If+the+Android+SDK+has+been+installed+to+a+custom+location%2C+please+use%0A++++++%60flutter+config+--android-sdk%60+to+update+to+that+location.%0A%0A%0A%1B%5B31m%5B%E2%9C%97%5D%1B%5B39m+Xcode+-+develop+for+iOS+and+macOS+%5B325ms%5D%0A++++%1B%5B31m%E2%9C%97%1B%5B39m+Xcode+installation+is+incomplete%3B+a+full+installation+is+necessary+for+iOS+and+macOS+development.%0A++++++Download+at%3A+https%3A%2F%2Fdeveloper.apple.com%2Fxcode%2F%0A++++++Or+install+Xcode+via+the+App+Store.%0A++++++Once+installed%2C+run%3A%0A++++++++sudo+xcode-select+--switch+%2FApplications%2FXcode.app%2FContents%2FDeveloper%0A++++++++sudo+xcodebuild+-runFirstLaunch%0A++++%1B%5B31m%E2%9C%97%1B%5B39m+CocoaPods+not+installed.%0A++++++++CocoaPods+is+a+package+manager+for+iOS+or+macOS+platform+code.%0A++++++++Without+CocoaPods%2C+plugins+will+not+work+on+iOS+or+macOS.%0A++++++++For+more+info%2C+see+https%3A%2F%2Fflutter.dev%2Fto%2Fplatform-plugins%0A++++++For+installation+instructions%2C+see+https%3A%2F%2Fguides.cocoapods.org%2Fusing%2Fgetting-started.html%23installation%0A%0A%1B%5B32m%5B%E2%9C%93%5D%1B%5B39m+Chrome+-+develop+for+the+web+%5B141ms%5D%0A++++%1B%5B32m%E2%80%A2%1B%5B39m+Chrome+at+%2FApplications%2FGoogle+Chrome.app%2FContents%2FMacOS%2FGoogle+Chrome%0A%0A%1B%5B31m%5B%E2%98%A0%5D%1B%5B39m+Connected+device+%28the+doctor+check+crashed%29%0A++++%1B%5B31m%E2%9C%97%1B%5B39m+Due+to+an+error%2C+the+doctor+check+did+not+complete.+If+the+error+message+below+is+not+helpful%2C+please+let+us+know+about+this+issue+at+https%3A%2F%2Fgithub.com%2Fflutter%2Fflutter%2Fissues.%0A++++%1B%5B31m%E2%9C%97%1B%5B39m+ProcessException%3A+Failed+to+find+%22sw_vers%22+in+the+search+path.%0A++++++++Command%3A+sw_vers+%0A++++%1B%5B32m%E2%80%A2%1B%5B39m+%230++++++LocalProcessManager.runSync+%28package%3Aprocess%2Fsrc%2Finterface%2Flocal_process_manager.dart%3A118%3A7%29%0A++++++%231++++++ErrorHandlingProcessManager.runSync.%3Canonymous+closure%3E+%28package%3Aflutter_tools%2Fsrc%2Fbase%2Ferror_handling_io.dart%3A680%3A26%29%0A++++++%232++++++_runSync+%28package%3Aflutter_tools%2Fsrc%2Fbase%2Ferror_handling_io.dart%3A552%3A14%29%0A++++++%233++++++ErrorHandlingProcessManager.runSync+%28package%3Aflutter_tools%2Fsrc%2Fbase%2Ferror_handling_io.dart%3A678%3A12%29%0A++++++%234++++++_DefaultProcessUtils.runSync+%28package%3Aflutter_tools%2Fsrc%2Fbase%2Fprocess.dart%3A484%3A51%29%0A++++++%235++++++_MacOSUtils.name+%28package%3Aflutter_tools%2Fsrc%2Fbase%2Fos.dart%3A379%3A23%29%0A++++++%236++++++DesktopDevice.sdkNameAndVersion+%28package%3Aflutter_tools%2Fsrc%2Fdesktop_device.dart%3A83%3A71%29%0A++++++%237++++++Device.descriptions+%28package%3Aflutter_tools%2Fsrc%2Fdevice.dart%3A828%3A25%29%0A++++++%3Casynchronous+suspension%3E%0A++++++%238++++++DeviceValidator.validateImpl+%28package%3Aflutter_tools%2Fsrc%2Fdoctor.dart%3A748%3A28%29%0A++++++%3Casynchronous+suspension%3E%0A++++++%239++++++DoctorValidator.validate+%28package%3Aflutter_tools%2Fsrc%2Fdoctor_validator.dart%3A58%3A37%29%0A++++++%3Casynchronous+suspension%3E%0A++++++%2310+++++Future.any.onValue+%28dart%3Aasync%2Ffuture.dart%3A637%3A5%29%0A++++++%3Casynchronous+suspension%3E%0A%0A%0A%1B%5B33m%5B%21%5D%1B%5B39m+Network+resources+%5B140ms%5D%0A++++%1B%5B31m%E2%9C%97%1B%5B39m+A+network+error+occurred+while+checking+%22https%3A%2F%2Fpub.dev%2F%22%3A+Failed+host+lookup%3A+%27pub.dev%27%0A++++%1B%5B31m%E2%9C%97%1B%5B39m+A+network+error+occurred+while+checking+%22https%3A%2F%2Fstorage.googleapis.com%2F%22%3A+Failed+host+lookup%3A+%27storage.googleapis.com%27%0A++++%1B%5B31m%E2%9C%97%1B%5B39m+A+network+error+occurred+while+checking+%22https%3A%2F%2Fmaven.google.com%2F%22%3A+Failed+host+lookup%3A+%27maven.google.com%27%0A++++%1B%5B31m%E2%9C%97%1B%5B39m+A+network+error+occurred+while+checking+%22https%3A%2F%2Fcocoapods.org%2F%22%3A+Failed+host+lookup%3A+%27cocoapods.org%27%0A++++%1B%5B31m%E2%9C%97%1B%5B39m+A+network+error+occurred+while+checking+%22https%3A%2F%2Fgithub.com%2F%22%3A+Failed+host+lookup%3A+%27github.com%27%0A%0A%1B%5B33m%21%1B%5B39m+Doctor+found+issues+in+5+categories.%0A%0A%60%60%60%0A%0A%23%23+Flutter+Application+Metadata%0A%2A%2AType%2A%2A%3A+app%0A%2A%2AVersion%2A%2A%3A+1.0.0%2B1%0A%2A%2AMaterial%2A%2A%3A+true%0A%2A%2AAndroid+X%2A%2A%3A+false%0A%2A%2AModule%2A%2A%3A+false%0A%2A%2APlugin%2A%2A%3A+false%0A%2A%2AAndroid+package%2A%2A%3A+null%0A%2A%2AiOS+bundle+identifier%2A%2A%3A+null%0A%2A%2ACreation+channel%2A%2A%3A+stable%0A%2A%2ACreation+framework+version%2A%2A%3A+6fba2447e95c451518584c35e25f5433f14d888c%0A%23%23%23+Plugins%0Aam4xf52mcp7glghl1fspm6w90wb0kidl-pub-audioplayers_darwin-6.3.0%0A732p0scywschn9hjs9f96i4fr5m72aff-pub-battery_plus-7.0.0%0Amkjvyssqzkj26i45a81afx7x2y35qnmi-pub-connectivity_plus-7.0.0%0Anjspkxs0ljp1s09r4dz6rdg56jpcqn16-pub-device_info_plus-12.3.0%0Awn8wbf6170y8l03496b6s27nhz0gligb-file_picker-10.3.7%0Acrzs35q181212rn0w2rxj9v37shw1jih-pub-geolocator_apple-2.3.13%0Awfz32dlqv64xr1xz05wz8jl5m5ajz046-pub-google_mobile_ads-6.0.0%0A5y4w83w99gwflskx5bd6jk64i2gi98i9-flutter-sdk-integration_test%0Ay7sjk0j0yfb06f8ypfl3yz1ipaplqx2l-pub-media_kit_libs_ios_video-1.1.4%0Av9h58wim63ll1vvpwah1l0f1grx82ja1-pub-media_kit_video-2.0.1%0A0gzckm19ssq4j8hdbjnwpxzkkh13kdr5-pub-package_info_plus-9.0.0%0A0p3m4a138vxlc7ixwf322yga4iiqfd69-pub-path_provider_foundation-2.5.1%0Ayps7p5b57xim8lq9cr83hx5qvlmr9crx-pub-permission_handler_apple-9.4.7%0Azzgmynhi758lb8kjav4dz72pf0havzjq-pub-record_ios-1.1.5%0Aih0wcfv4k3lyifvrl61waanyca2kxgx2-pub-rive_common-0.4.15%0Avclkq28k0dd29wlr1m6lg5xd0v9zvz4s-pub-screen_brightness_ios-2.1.2%0Al20mrv4n55krhpszgmrv4w5y5a3s3n70-pub-sensors_plus-7.0.0%0Ay3nvv55x767i0zpc5swdf06il853z6iq-pub-share_plus-12.0.1%0Avc21lzrw97scd7nabm44s9m78rn9ylr5-pub-shared_preferences_foundation-2.5.6%0A4z44cgqzq3m1nvsm7vgmpdgsmy1bpmr7-pub-torch_light-1.1.0%0Acd1snk160ccz0y02axpjdyac61w83x8j-pub-url_launcher_ios-6.3.6%0Azkddx2lhhwcqcwlhghxa5baynl1a1051-pub-wakelock_plus-1.4.0%0Ann1cqssdsw73sd14d2crxkfrimmccrs3-pub-webview_flutter_wkwebview-3.23.4%0Anpb78sqcy77yjvmsi94mwp1s5ljiy1pk-pub-audioplayers_android-5.2.1%0Aj961y6c6n4hqyf1vjvb36n4b03myqy6c-pub-flutter_plugin_android_lifecycle-2.0.33%0Ag4jmc2s33la5340naf2s1kvaka4jsbmi-pub-geolocator_android-5.0.2%0A152hcdfk2qi5jjmqbcygkd0abydk9qlr-pub-media_kit_libs_android_video-1.3.8%0Aqsl59sx7571y959yzfbhnbf1kvhby71d-pub-path_provider_android-2.2.22%0An29kywy7r3dpppx4vm2b6hw5l365l52m-pub-permission_handler_android-13.0.1%0A6hqgwgx9nf2gz8n4j40w6nx5n40v8qc7-pub-record_android-1.4.5%0A5spz11by85i0mzaycya3f0hgfhpiq8h7-pub-screen_brightness_android-2.1.3%0Aqmvbpl91hzgh7jvd1cr0max2d6972kd4-pub-shared_preferences_android-2.4.17%0A5casy2bhm0nka51rddnyk2l7hl2rzs7k-pub-url_launcher_android-6.3.28%0Ai5dp1zkxlwz9193kv819hgd3ii1c8if2-pub-webview_flutter_android-4.10.9%0A3m2xbarm79lhxmzab1qvq5h1g4gmdacw-pub-media_kit_libs_macos_video-1.1.4%0Azz5h4nw700qb5bvawkx4kkbldg6ks16s-pub-record_macos-1.1.2%0Afh49s9n1xgmcwlbivxj3pgw9igqxdjqg-pub-screen_brightness_macos-2.1.1%0A017sf8xx6jy19pgvx8kzxs8i6cskq7ng-pub-screen_retriever_macos-0.2.0%0Alqj0s1fafgyjpkrdcvm5fwzk52hp3282-pub-url_launcher_macos-3.2.5%0Arg0j1wg0wv7m050gyf287z0s85p7g1gx-pub-window_manager-0.5.1%0A333mg072n4x3d2s90fnmji4kx7l11981-pub-window_to_front-0.0.3%0A1hyzb4nyi9y6y6kbnf41m4a0dx9x9nlm-pub-audioplayers_linux-4.2.1%0Adyici006v315fw1bzb8xf87qvi7i0c36-pub-geolocator_linux-0.2.3%0Al2aiq8c3ph8jvdsg8apqlxhm9if7caii-media_kit_libs_linux-1.2.1%0Armfqcn8607agy59ibwa3grp06wp39674-pub-path_provider_linux-2.2.1%0Aq8cf3da6l22ly6mh22pi7x1scl0f1kil-pub-record_linux-1.2.1%0A8qxarb9qgb2vwxmrak23a1sdf0n4w9vm-pub-screen_retriever_linux-0.2.0%0Am9g6ppy8yq0jnm0h2lxbyvv7lampgs8k-pub-shared_preferences_linux-2.4.1%0A83v7i7kj3zamnmmv9k3i8arrq8bhqrm5-pub-url_launcher_linux-3.2.2%0A1nc6ml9iga8ailspvkyg76ab6apiwzn5-pub-audioplayers_windows-4.2.1%0Afrqc100sc0vkpg37kbj3mnz0k417899x-pub-geolocator_windows-0.2.5%0A24q9g2hxj766lb3689s15agqxyql80v4-pub-media_kit_libs_windows_video-1.0.11%0Acksvcscvx4zrqmy7anysjw61hfx0w6ii-pub-path_provider_windows-2.3.0%0Ah1cpxb4j2rldwy0401dbw9wqrhwjhqw2-pub-permission_handler_windows-0.2.1%0Afbi1gpgch6fpaxh3s2ib065154hvjz4f-pub-record_windows-1.0.7%0Anyaynrl8p147py9dxaby4dda8cmkbzk5-pub-screen_brightness_windows-2.1.0%0Aabx2jwzsj0zbbr9qd2rq9b478gllr6z1-pub-screen_retriever_windows-0.2.0%0Abzn7nlyk7kxin1mzfy8haiw829h9fk5j-pub-shared_preferences_windows-2.4.1%0A69g8jqj2sp9xz938xzh2490xdv16yfm6-pub-url_launcher_windows-3.1.5%0Aq4ynp9jh6yg0blanxaxamshwhd4k87fj-pub-audioplayers_web-5.1.1%0Ax4qzsm7jq7vvl03ypz5wjv07m1qj88x8-pub-geolocator_web-4.1.3%0Arn31z3rb8qh9xkzqrxyhkwcik70sa42c-pub-permission_handler_html-0.1.3%2B5%0Ay06jkmmv1zv550acn20sx3r5z4ygr1p0-pub-record_web-1.2.2%0Ax080ybjxp2sf2rvbsc7c9fdwh6d74sjw-pub-shared_preferences_web-2.4.3%0A68i2kb47chmgrb8qzsihajn9nxvadg6n-pub-url_launcher_web-2.4.1%0A1ighrfzrwrcj5r2756vgp0d9qqxybw7w-pub-webview_flutter_web-0.2.3%2B4%0A%0A&amp;labels=tool%2Csevere%3A+crash

[   +5 ms] Running 2 shutdown hooks
[   +1 ms] Shutdown hooks complete
[  +20 ms] exiting with code 1</pre>

python313Packages.mpv
<pre>FAILED tests/test_mpv.py::TestStreams::test_custom_stream - FileNotFoundError: [Errno 2] No such file or directory: &#x27;Xvfb&#x27;
FAILED tests/test_mpv.py::TestStreams::test_play_bytes - FileNotFoundError: [Errno 2] No such file or directory: &#x27;Xvfb&#x27;
FAILED tests/test_mpv.py::TestStreams::test_play_context - FileNotFoundError: [Errno 2] No such file or directory: &#x27;Xvfb&#x27;
FAILED tests/test_mpv.py::TestStreams::test_python_stream - FileNotFoundError: [Errno 2] No such file or directory: &#x27;Xvfb&#x27;
FAILED tests/test_mpv.py::TestStreams::test_python_stream_exception - FileNotFoundError: [Errno 2] No such file or directory: &#x27;Xvfb&#x27;
FAILED tests/test_mpv.py::TestStreams::test_stream_open_exception - FileNotFoundError: [Errno 2] No such file or directory: &#x27;Xvfb&#x27;
FAILED tests/test_mpv.py::TestStreams::test_stream_open_forward - FileNotFoundError: [Errno 2] No such file or directory: &#x27;Xvfb&#x27;
FAILED tests/test_mpv.py::TestLifecycle::test_log_handler - FileNotFoundError: [Errno 2] No such file or directory: &#x27;Xvfb&#x27;
FAILED tests/test_mpv.py::TestLifecycle::test_wait_for_event - FileNotFoundError: [Errno 2] No such file or directory: &#x27;Xvfb&#x27;
FAILED tests/test_mpv.py::TestLifecycle::test_wait_for_event_shutdown - FileNotFoundError: [Errno 2] No such file or directory: &#x27;Xvfb&#x27;
FAILED tests/test_mpv.py::TestLifecycle::test_wait_for_property_event_overflow - FileNotFoundError: [Errno 2] No such file or directory: &#x27;Xvfb&#x27;
FAILED tests/test_mpv.py::TestLifecycle::test_wait_for_property_negative - FileNotFoundError: [Errno 2] No such file or directory: &#x27;Xvfb&#x27;
FAILED tests/test_mpv.py::TestLifecycle::test_wait_for_property_positive - FileNotFoundError: [Errno 2] No such file or directory: &#x27;Xvfb&#x27;
FAILED tests/test_mpv.py::TestLifecycle::test_wait_for_property_shutdown - FileNotFoundError: [Errno 2] No such file or directory: &#x27;Xvfb&#x27;
FAILED tests/test_mpv.py::TestLifecycle::test_wait_for_shutdown - FileNotFoundError: [Errno 2] No such file or directory: &#x27;Xvfb&#x27;
FAILED tests/test_mpv.py::CommandTests::test_async_command - FileNotFoundError: [Errno 2] No such file or directory: &#x27;Xvfb&#x27;
FAILED tests/test_mpv.py::CommandTests::test_loadfile_with_subtitles - FileNotFoundError: [Errno 2] No such file or directory: &#x27;Xvfb&#x27;
FAILED tests/test_mpv.py::RegressionTests::test_instance_method_property_observer - FileNotFoundError: [Errno 2] No such file or directory: &#x27;Xvfb&#x27;
FAILED tests/test_mpv.py::RegressionTests::test_unobserve_property_runtime_error - FileNotFoundError: [Errno 2] No such file or directory: &#x27;Xvfb&#x27;
================= 40 failed, 4 passed, 3 deselected in 12.59s ==================</pre>

python314Packages.mpv
<pre>FAILED tests/test_mpv.py::TestStreams::test_custom_stream - FileNotFoundError: [Errno 2] No such file or directory: &#x27;Xvfb&#x27;
FAILED tests/test_mpv.py::TestStreams::test_play_bytes - FileNotFoundError: [Errno 2] No such file or directory: &#x27;Xvfb&#x27;
FAILED tests/test_mpv.py::TestStreams::test_play_context - FileNotFoundError: [Errno 2] No such file or directory: &#x27;Xvfb&#x27;
FAILED tests/test_mpv.py::TestStreams::test_python_stream - FileNotFoundError: [Errno 2] No such file or directory: &#x27;Xvfb&#x27;
FAILED tests/test_mpv.py::TestStreams::test_python_stream_exception - FileNotFoundError: [Errno 2] No such file or directory: &#x27;Xvfb&#x27;
FAILED tests/test_mpv.py::TestStreams::test_stream_open_exception - FileNotFoundError: [Errno 2] No such file or directory: &#x27;Xvfb&#x27;
FAILED tests/test_mpv.py::TestStreams::test_stream_open_forward - FileNotFoundError: [Errno 2] No such file or directory: &#x27;Xvfb&#x27;
FAILED tests/test_mpv.py::TestLifecycle::test_log_handler - FileNotFoundError: [Errno 2] No such file or directory: &#x27;Xvfb&#x27;
FAILED tests/test_mpv.py::TestLifecycle::test_wait_for_event - FileNotFoundError: [Errno 2] No such file or directory: &#x27;Xvfb&#x27;
FAILED tests/test_mpv.py::TestLifecycle::test_wait_for_event_shutdown - FileNotFoundError: [Errno 2] No such file or directory: &#x27;Xvfb&#x27;
FAILED tests/test_mpv.py::TestLifecycle::test_wait_for_property_event_overflow - FileNotFoundError: [Errno 2] No such file or directory: &#x27;Xvfb&#x27;
FAILED tests/test_mpv.py::TestLifecycle::test_wait_for_property_negative - FileNotFoundError: [Errno 2] No such file or directory: &#x27;Xvfb&#x27;
FAILED tests/test_mpv.py::TestLifecycle::test_wait_for_property_positive - FileNotFoundError: [Errno 2] No such file or directory: &#x27;Xvfb&#x27;
FAILED tests/test_mpv.py::TestLifecycle::test_wait_for_property_shutdown - FileNotFoundError: [Errno 2] No such file or directory: &#x27;Xvfb&#x27;
FAILED tests/test_mpv.py::TestLifecycle::test_wait_for_shutdown - FileNotFoundError: [Errno 2] No such file or directory: &#x27;Xvfb&#x27;
FAILED tests/test_mpv.py::CommandTests::test_async_command - FileNotFoundError: [Errno 2] No such file or directory: &#x27;Xvfb&#x27;
FAILED tests/test_mpv.py::CommandTests::test_loadfile_with_subtitles - FileNotFoundError: [Errno 2] No such file or directory: &#x27;Xvfb&#x27;
FAILED tests/test_mpv.py::RegressionTests::test_instance_method_property_observer - FileNotFoundError: [Errno 2] No such file or directory: &#x27;Xvfb&#x27;
FAILED tests/test_mpv.py::RegressionTests::test_unobserve_property_runtime_error - FileNotFoundError: [Errno 2] No such file or directory: &#x27;Xvfb&#x27;
================= 40 failed, 4 passed, 3 deselected in 14.03s ==================</pre>

supersonic
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/dygwqhx386g99li349fah088s6h4kjws-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Building subPackage .
# github.com/dweymouth/supersonic
/nix/store/38idfbqyw3p8xaslv6bnrig62pj7qy6i-go-1.26.4/share/go/pkg/tool/darwin_arm64/link: running clang failed: exit status 1
/nix/store/yn81qpksaxk576qb807fsck5ch7zmj6c-clang-wrapper-21.1.8/bin/clang -arch arm64 -Wl,-headerpad,1144 -o $WORK/b001/exe/a.out -Qunused-arguments /nix/var/nix/builds/nix-52032-4003689181/go-link-3166404036/go.o /nix/var/nix/builds/nix-52032-4003689181/go-link-3166404036/000000.o /nix/var/nix/builds/nix-52032-4003689181/go-link-3166404036/000001.o /nix/var/nix/builds/nix-52032-4003689181/go-link-3166404036/000002.o /nix/var/nix/builds/nix-52032-4003689181/go-link-3166404036/000003.o /nix/var/nix/builds/nix-52032-4003689181/go-link-3166404036/000004.o /nix/var/nix/builds/nix-52032-4003689181/go-link-3166404036/000005.o /nix/var/nix/builds/nix-52032-4003689181/go-link-3166404036/000006.o /nix/var/nix/builds/nix-52032-4003689181/go-link-3166404036/000007.o /nix/var/nix/builds/nix-52032-4003689181/go-link-3166404036/000008.o /nix/var/nix/builds/nix-52032-4003689181/go-link-3166404036/000009.o /nix/var/nix/builds/nix-52032-4003689181/go-link-3166404036/000010.o /nix/var/nix/builds/nix-52032-4003689181/go-link-3166404036/000011.o /nix/var/nix/builds/nix-52032-4003689181/go-link-3166404036/000012.o /nix/var/nix/builds/nix-52032-4003689181/go-link-3166404036/000013.o /nix/var/nix/builds/nix-52032-4003689181/go-link-3166404036/000014.o /nix/var/nix/builds/nix-52032-4003689181/go-link-3166404036/000015.o /nix/var/nix/builds/nix-52032-4003689181/go-link-3166404036/000016.o /nix/var/nix/builds/nix-52032-4003689181/go-link-3166404036/000017.o /nix/var/nix/builds/nix-52032-4003689181/go-link-3166404036/000018.o /nix/var/nix/builds/nix-52032-4003689181/go-link-3166404036/000019.o /nix/var/nix/builds/nix-52032-4003689181/go-link-3166404036/000020.o /nix/var/nix/builds/nix-52032-4003689181/go-link-3166404036/000021.o /nix/var/nix/builds/nix-52032-4003689181/go-link-3166404036/000022.o /nix/var/nix/builds/nix-52032-4003689181/go-link-3166404036/000023.o /nix/var/nix/builds/nix-52032-4003689181/go-link-3166404036/000024.o /nix/var/nix/builds/nix-52032-4003689181/go-link-3166404036/000025.o /nix/var/nix/builds/nix-52032-4003689181/go-link-3166404036/000026.o /nix/var/nix/builds/nix-52032-4003689181/go-link-3166404036/000027.o /nix/var/nix/builds/nix-52032-4003689181/go-link-3166404036/000028.o /nix/var/nix/builds/nix-52032-4003689181/go-link-3166404036/000029.o /nix/var/nix/builds/nix-52032-4003689181/go-link-3166404036/000030.o /nix/var/nix/builds/nix-52032-4003689181/go-link-3166404036/000031.o /nix/var/nix/builds/nix-52032-4003689181/go-link-3166404036/000032.o /nix/var/nix/builds/nix-52032-4003689181/go-link-3166404036/000033.o /nix/var/nix/builds/nix-52032-4003689181/go-link-3166404036/000034.o /nix/var/nix/builds/nix-52032-4003689181/go-link-3166404036/000035.o /nix/var/nix/builds/nix-52032-4003689181/go-link-3166404036/000036.o /nix/var/nix/builds/nix-52032-4003689181/go-link-3166404036/000037.o /nix/var/nix/builds/nix-52032-4003689181/go-link-3166404036/000038.o /nix/var/nix/builds/nix-52032-4003689181/go-link-3166404036/000039.o /nix/var/nix/builds/nix-52032-4003689181/go-link-3166404036/000040.o /nix/var/nix/builds/nix-52032-4003689181/go-link-3166404036/000041.o /nix/var/nix/builds/nix-52032-4003689181/go-link-3166404036/000042.o /nix/var/nix/builds/nix-52032-4003689181/go-link-3166404036/000043.o /nix/var/nix/builds/nix-52032-4003689181/go-link-3166404036/000044.o /nix/var/nix/builds/nix-52032-4003689181/go-link-3166404036/000045.o /nix/var/nix/builds/nix-52032-4003689181/go-link-3166404036/000046.o /nix/var/nix/builds/nix-52032-4003689181/go-link-3166404036/000047.o /nix/var/nix/builds/nix-52032-4003689181/go-link-3166404036/000048.o /nix/var/nix/builds/nix-52032-4003689181/go-link-3166404036/000049.o /nix/var/nix/builds/nix-52032-4003689181/go-link-3166404036/000050.o /nix/var/nix/builds/nix-52032-4003689181/go-link-3166404036/000051.o /nix/var/nix/builds/nix-52032-4003689181/go-link-3166404036/000052.o /nix/var/nix/builds/nix-52032-4003689181/go-link-3166404036/000053.o /nix/var/nix/builds/nix-52032-4003689181/go-link-3166404036/000054.o /nix/var/nix/builds/nix-52032-4003689181/go-link-3166404036/000055.o /nix/var/nix/builds/nix-52032-4003689181/go-link-3166404036/000056.o /nix/var/nix/builds/nix-52032-4003689181/go-link-3166404036/000057.o /nix/var/nix/builds/nix-52032-4003689181/go-link-3166404036/000058.o /nix/var/nix/builds/nix-52032-4003689181/go-link-3166404036/000059.o /nix/var/nix/builds/nix-52032-4003689181/go-link-3166404036/000060.o /nix/var/nix/builds/nix-52032-4003689181/go-link-3166404036/000061.o /nix/var/nix/builds/nix-52032-4003689181/go-link-3166404036/000062.o /nix/var/nix/builds/nix-52032-4003689181/go-link-3166404036/000063.o /nix/var/nix/builds/nix-52032-4003689181/go-link-3166404036/000064.o /nix/var/nix/builds/nix-52032-4003689181/go-link-3166404036/000065.o /nix/var/nix/builds/nix-52032-4003689181/go-link-3166404036/000066.o /nix/var/nix/builds/nix-52032-4003689181/go-link-3166404036/000067.o /nix/var/nix/builds/nix-52032-4003689181/go-link-3166404036/000068.o /nix/var/nix/builds/nix-52032-4003689181/go-link-3166404036/000069.o /nix/var/nix/builds/nix-52032-4003689181/go-link-3166404036/000070.o /nix/var/nix/builds/nix-52032-4003689181/go-link-3166404036/000071.o /nix/var/nix/builds/nix-52032-4003689181/go-link-3166404036/000072.o /nix/var/nix/builds/nix-52032-4003689181/go-link-3166404036/000073.o /nix/var/nix/builds/nix-52032-4003689181/go-link-3166404036/000074.o -O2 -g -framework Cocoa -framework MediaPlayer -L/opt/homebrew/lib -L/opt/local/lib -lobjc -O2 -g -lobjc -O2 -g -framework Foundation -framework Foundation -framework Foundation -framework UserNotifications -lobjc -lresolv -O2 -g -L/opt/homebrew/lib -L/opt/local/lib -O2 -g -L/opt/homebrew/lib -L/opt/local/lib -lmpv -O2 -g -framework CoreFoundation -O2 -g -framework Foundation -lobjc -O2 -g -framework Foundation -framework AppKit -framework Foundation -framework AppKit -lobjc -O2 -g -framework Foundation -lobjc -O2 -g -lobjc -O2 -g -framework Cocoa -framework IOKit -framework CoreVideo -framework OpenGL -O2 -g -framework Cocoa -lobjc -framework CoreFoundation -framework Security -O2 -g -framework OpenGL -framework OpenGL
/nix/store/pnd38c1w69ajjfmpsajbz7i72jd2i62v-cctools-binutils-darwin-wrapper-1010.6/bin/ld: line 292: 66375 Trace/BPT trap: 5          /nix/store/zhb8xrwn0mp0xk3argfbh8w73c4cipqs-cctools-binutils-darwin-1010.6/bin/ld &quot;@$responseFile&quot;
clang: error: linker command failed with exit code 133 (use -v to see invocation)</pre>

switchfin
<pre>[ 94%] Building CXX object CMakeFiles/Switchfin.dir/app/src/view/presenter.cpp.o
[ 94%] Building CXX object CMakeFiles/Switchfin.dir/app/src/view/recycling_grid.cpp.o
[ 95%] Building CXX object CMakeFiles/Switchfin.dir/app/src/view/recyling_video.cpp.o
[ 95%] Building CXX object CMakeFiles/Switchfin.dir/app/src/view/search_list.cpp.o
[ 96%] Building CXX object CMakeFiles/Switchfin.dir/app/src/view/selector_cell.cpp.o
[ 97%] Building CXX object CMakeFiles/Switchfin.dir/app/src/view/svg_image.cpp.o
[ 97%] Building CXX object CMakeFiles/Switchfin.dir/app/src/view/text_box.cpp.o
[ 98%] Building CXX object CMakeFiles/Switchfin.dir/app/src/view/video_card.cpp.o
[ 98%] Building CXX object CMakeFiles/Switchfin.dir/app/src/view/video_profile.cpp.o
[ 98%] Building CXX object CMakeFiles/Switchfin.dir/app/src/view/video_source.cpp.o
[ 99%] Building CXX object CMakeFiles/Switchfin.dir/app/src/view/video_progress_slider.cpp.o
1 warning generated.
[100%] Building CXX object CMakeFiles/Switchfin.dir/app/src/view/video_view.cpp.o
Copying OS X content Switchfin.app/Contents/Resources/app.icns
[100%] Linking CXX executable Switchfin.app/Contents/MacOS/Switchfin
ld: library not found for -lstdc++fs
clang++: error: linker command failed with exit code 1 (use -v to see invocation)
make[2]: *** [CMakeFiles/Switchfin.dir/build.make:1251: Switchfin.app/Contents/MacOS/Switchfin] Error 1
make[1]: *** [CMakeFiles/Makefile2:238: CMakeFiles/Switchfin.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>
