From: "gregorywaynepower" <gregorywaynepower@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: discord: Scaling on KDE Wayland is way too large.
Date: Tue, 11 Aug 2026 22:10:12 +0000
Message-ID: <551645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/551645
X-GitHub-Login: gregorywaynepower
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

When Discord launches, the screen scaling is far too large on KDE Wayland.

### Steps to reproduce

Update most recent nixos-unstable branch, launch Discord.

### Expected behaviour

I would expect scaling to not be as large.

### Screenshots

#### Expected Behavior

https://github.com/user-attachments/assets/971de4fa-d3cc-4ad1-952d-eb741afa69ff

#### Current Behavior

https://github.com/user-attachments/assets/1dd65f66-a881-4cb0-aa95-e8c832cb9dd0

### Relevant log output
```console
discord --trace-deprecation

[Nix] Disabling updates already done
Discord 1.0.152
App ready
(node:20907) [DEP0040] DeprecationWarning: The `punycode` module is deprecated. Please use a userland alternative instead.
    at node:punycode:7:10
    at BuiltinModule.compileForInternalLoader (node:internal/bootstrap/realm:398:7)
    at BuiltinModule.compileForPublicLoader (node:internal/bootstrap/realm:337:10)
    at loadBuiltinModule (node:internal/modules/helpers:126:7)
    at loadBuiltinWithHooks (node:internal/modules/cjs/loader:1257:15)
    at node:internal/modules/cjs/loader:1352:48
    at Module._load (node:electron/js2c/node_init:2:18095)
    at wrapModuleLoad (node:internal/modules/cjs/loader:262:19)
    at Module.<anonymous> (node:internal/modules/cjs/loader:1624:12)
    at Module.patchedRequire (/nix/store/qs04dns5dvbj5q2xjcjbjj98rksl6msc-discord-1.0.152/opt/Discord/resources/app.asar/bundle.js:517:210645)
Starting app.
Starting updater.
8/11/2026, 6:06:53 PM EDT [Modules] Modules initializing
8/11/2026, 6:06:53 PM EDT [Modules] Distribution: remote
8/11/2026, 6:06:53 PM EDT [Modules] Host updates: disabled
8/11/2026, 6:06:53 PM EDT [Modules] Module updates: enabled
8/11/2026, 6:06:53 PM EDT [Modules] Module install path: /home/gregorywpower/.config/discord/1.0.152/modules
8/11/2026, 6:06:53 PM EDT [Modules] Module installed file path: /home/gregorywpower/.config/discord/1.0.152/modules/installed.json
8/11/2026, 6:06:53 PM EDT [Modules] Module download path: /home/gregorywpower/.config/discord/1.0.152/modules/pending
splashScreen.initSplash(false)
blackbox: 8/11/2026, 6:06:53 PM EDT 0 

----------------------------------------------
MESA-EGL: warning: pci id for fd 17: 10de:1ed3, driver (null)
pci id for fd 18: 10de:1ed3, driver (null)
pci id for fd 19: 10de:1ed3, driver (null)
MESA-EGL: warning: egl: failed to create dri2 screen
MESA-EGL: warning: pci id for fd 17: 10de:1ed3, driver (null)
pci id for fd 18: 10de:1ed3, driver (null)
pci id for fd 19: 10de:1ed3, driver (null)
MESA-EGL: warning: egl: failed to create dri2 screen
MESA-EGL: warning: pci id for fd 17: 10de:1ed3, driver (null)
libva error: /run/opengl-driver/lib/dri/nvidia_drv_video.so init failed
[20966:0811/180653.832741:ERROR:media/gpu/vaapi/vaapi_wrapper.cc:1658] vaInitialize failed: operation failed
blackbox: 8/11/2026, 6:06:53 PM EDT 1 Discord starting: {"releaseChannel":"stable","sentryDist":"stable-linux-x64","sentryRelease":"discord-desktop-a5f122cee6cc2c2ac2ab98888187e190cbf3d7b1","version":"1.0.152","disableUpdater":false}, modulepath: /home/gregorywpower/.config/discord/module_data
blackbox: 8/11/2026, 6:06:53 PM EDT 2 ✅ webContents.created web1 "index.html"
blackbox: 8/11/2026, 6:06:53 PM EDT 3 ✅ window.created win1 "discord"
Trace: 'console-message' arguments are deprecated and will be removed. Please use Event<WebContentsConsoleMessageEventParams> object instead.
    at console.trace (/nix/store/qs04dns5dvbj5q2xjcjbjj98rksl6msc-discord-1.0.152/opt/Discord/resources/app.asar/bundle.js:491:50485)
    at log (node:electron/js2c/browser_init:2:141560)
    at node:electron/js2c/browser_init:2:141423
    at WebContents.<anonymous> (node:electron/js2c/browser_init:2:108110)
    at WebContents.emit (node:events:509:28)
    at emitter.emit (/nix/store/qs04dns5dvbj5q2xjcjbjj98rksl6msc-discord-1.0.152/opt/Discord/resources/app.asar/bundle.js:505:106132)
18:06:53.884 › splashScreenPreload: signalReady
splashScreen: SPLASH_SCREEN_READY
splashScreen.webContentsSend: SPLASH_SCREEN_QUOTE SPLASH_SCREEN_QUOTE [ 'Hold Tight — Loading Discord' ]
8/11/2026, 6:06:53 PM EDT [Modules] No updates to install
splashScreen: no-pending-updates
8/11/2026, 6:06:53 PM EDT [Modules] Host is up to date.
8/11/2026, 6:06:53 PM EDT [Modules] Checking for module updates at https://discord.com/api/modules/stable/versions.json
splashScreen: checking-for-updates
splashScreen.updateSplashState checking-for-updates checking-for-updates {}
splashScreen.webContentsSend: SPLASH_UPDATE_STATE SPLASH_UPDATE_STATE [ { status: 'checking-for-updates' } ]
8/11/2026, 6:06:53 PM EDT [Modules] No module updates available.
splashScreen: update-check-finished true 0 false
splashScreen.launchMainWindow: false
Optional module ./ElectronTestRpc was not included.
Clearing GPU cache...
splashScreen.updateSplashState launching launching {}
splashScreen.webContentsSend: SPLASH_UPDATE_STATE SPLASH_UPDATE_STATE [ { status: 'launching' } ]
blackbox: 8/11/2026, 6:06:53 PM EDT 4 ✅ webContents.created web2 ""
18:06:53.921 › splashScreenPreload: onStateUpdate: {"status":"checking-for-updates"}
18:06:53.922 › splashScreenPreload: onStateUpdate: {"status":"launching"}
Clearing code cache...
blackbox: 8/11/2026, 6:06:53 PM EDT 5 ✅ window.created win2 "Discord"
(node:20907) [DEP0169] DeprecationWarning: `url.parse()` behavior is not standardized and prone to errors that have security implications. Use the WHATWG URL API instead. CVEs are not issued for `url.parse()` vulnerabilities.
    at Object.urlParse [as parse] (node:url:136:13)
    at exports.checkUrlOriginMatches (/nix/store/qs04dns5dvbj5q2xjcjbjj98rksl6msc-discord-1.0.152/opt/Discord/modules/discord_desktop_core/core.asar/bundle.js:6:8845)
    at Function.<anonymous> (/nix/store/qs04dns5dvbj5q2xjcjbjj98rksl6msc-discord-1.0.152/opt/Discord/modules/discord_desktop_core/core.asar/bundle.js:1:114299)
    at WebContents.loadURL (node:electron/js2c/browser_init:2:100288)
    at BrowserWindow.loadURL (node:electron/js2c/browser_init:2:20204)
    at loadMainPage (/nix/store/qs04dns5dvbj5q2xjcjbjj98rksl6msc-discord-1.0.152/opt/Discord/modules/discord_desktop_core/core.asar/bundle.js:1:108707)
    at launchMainAppWindow (/nix/store/qs04dns5dvbj5q2xjcjbjj98rksl6msc-discord-1.0.152/opt/Discord/modules/discord_desktop_core/core.asar/bundle.js:1:121562)
blackbox: 8/11/2026, 6:06:53 PM EDT 6 ✅ webContents.did-finish-load web1
[ConnectivityTester 90gxcp] Sending DNS query: idt-90gxcp-msp7naow.loc-en-us.chk-webapp.res-ok.dur-0.v1.dc-telemetry.net
18:06:54.430 › [FAST CONNECT] wss://gateway.discord.gg/?encoding=etf&v=9&compress=zstd-stream, encoding: etf, version: 9
18:06:54.549 › [FAST CONNECT] sending identify
blackbox: 8/11/2026, 6:06:54 PM EDT 7 ✅ webContents.did-finish-load web2
18:06:54.646 › [libdiscore] [experiment_manager] Loaded experiments from cache
18:06:54.652 › [libdiscore] [BlockedDomainsStore] Deserialized 43876 hashes, revision 3083
18:06:54.835 › Initializing voice engine with audio subsystem: standard
[2026-08-11 18:06:54.872] [info] Wayland idle manager initialized successfully
18:06:54.963 › [DatabaseManager] active user changed (now: 194899313405591553, was: null, was: undefined)
legacyModuleUpdater: installed-module discord_krisp 1 1 true
legacyModuleUpdater: installed-module discord_game_utils 1 1 true
18:06:55.029 › [default] [BUILD INFO] Release Channel: stable, Build Number: 591071, Version Hash: 7f05e6f9684283cb581e0db6343a36f6e6466407
18:06:55.046 › [CloudSyncUtils] CloudSync is not supported on this platform
legacyModuleUpdater: installed-module discord_rpc 1 1 true
18:06:55.178 › [default] [NATIVE INFO] host 1.0.152, modules: discord_arborium: 1, discord_cloudsync: 1, discord_desktop_core: 2, discord_dispatch: 1, discord_erlpack: 1, discord_game_utils: 1, discord_krisp: 1, discord_modules: 1, discord_rpc: 1, discord_spellcheck: 1, discord_utils: 1, discord_voice: 1, discord_zstd: 1, build: null
mainScreen.UpdaterEvents: UPDATER_HISTORY_QUERY_AND_TRUNCATE
splashScreen.pageReady
18:06:55.182 › [libdiscore] The answer for life the universe and everything is: 42
mainScreen.UpdaterEvents: UPDATER_HISTORY_QUERY_AND_TRUNCATE
18:06:55.217 › [MediaEngineStore] OpenH264 is ready [object Object]
mainScreen.UpdaterEvents: UPDATER_HISTORY_QUERY_AND_TRUNCATE
mainScreen.UpdaterEvents: UPDATER_HISTORY_QUERY_AND_TRUNCATE
blackbox: 8/11/2026, 6:06:55 PM EDT 8 window.close win1
blackbox: 8/11/2026, 6:06:55 PM EDT 9 webContents.destroyed web1
blackbox: 8/11/2026, 6:06:55 PM EDT 10 window.closed win1
18:06:55.540 › [MediaEngineStore] Failed to load Krisp module: Failed to setup Krisp module, error code: -3
18:06:55.544 › [AVError] AV error reported: noise-canceller-error {"underlyingError":"NoiseCancellerError.KRISP_INIT_ERROR_UNSIGNED"}
18:06:56.175 › [RPCServer:WSS] Starting on 6463
18:06:56.178 › [RPCServer:IPC] Starting on /run/user/1000/discord-ipc-0
18:06:56.210 › [ConnectionStore] Socket is reconnecting because of starting new session
18:06:56.210 › [GatewaySocket] .connect() called, new state is WILL_RECONNECT
18:06:56.210 › [GatewaySocket] Setting connection state to WILL_RECONNECT
18:06:56.211 › [GatewaySocket] Setting connection state to CONNECTING
18:06:56.211 › [GatewaySocket] [CONNECT] wss://gateway.discord.gg, encoding: etf, version: 9, compression: zstd-stream
18:06:56.211 › [GatewaySocket] [FAST CONNECT] successfully took over websocket, state: [object Object]
18:06:56.211 › [GatewaySocket] [CONNECTED] wss://gateway.discord.gg/?encoding=etf&v=9&compress=zstd-stream in 0 ms
18:06:56.211 › [ConnectionStore] handleIdentify called [object Object]
18:06:56.211 › [GatewaySocket] Setting connection state to IDENTIFYING
18:06:56.211 › [GatewaySocket] [IDENTIFY, fast-connect]
18:06:56.211 › [GatewaySocket] [HELLO] via 
gateway-prd-arm-us-east1-d-09k4: 0, heartbeat interval: 41250, took 1 ms
18:06:56.214 › [WebVitals] Web-vitals monitoring started (sampleRate: 5%)
18:06:56.248 › [MediaEngineStore] OpenH264 cleanup [object Object]
18:06:56.250 › [WebVitals] TTFB: 240.90 (rating: good, delta: 240.90, navigationType: navigate)
18:06:56.279 › [WebVitals] FCP: 2332.00 (rating: needs-improvement, delta: 2332.00, navigationType: navigate)
18:06:56.280 › [WebVitals] LCP: 2332.00 (rating: good, delta: 2332.00, navigationType: navigate)
18:06:56.280 › [WebVitals] CLS: 0.00 (rating: good, delta: 0.00, navigationType: navigate)
18:06:56.293 › [WebVitals] LCP: 2360.00 (rating: good, delta: 28.00, navigationType: navigate)
18:06:58.548 › [GatewaySocket] [READY] took 2338ms, as f04fce25654fd3e2a18c577997b389a0
18:06:58.549 › [GatewaySocket] 
gateway-prd-arm-us-east1-d-09k4: 3443.815
|  id_created: 0.89
|  session_lookup_time: 0.303
|  session_lookup_finished: 0.01
|  sessions-prd-gcp-us-east1-d-74: 3413.913
|  |  start_session: 3316.984
|  |  |  prd-rpc-6d555fdbf8-fkq7p: 815.628
|  |  |  |  get_user: 50.088
|  |  |  |  get_guilds: 248.158
|  |  |  |  user_settings_proto: 0.144
|  |  |  |  relationships: 355.174
|  |  |  |  game_relationships: 0.007
|  |  |  |  friend_suggestion: 0.056
|  |  |  |  connections: 0.396
|  |  |  |  serialized_read_states: 0.009
|  |  |  |  send_scheduled_deletion_message: 0.013
|  |  |  |  sanitize_premium_perks: 0.006
|  |  |  |  guild_join_requests: 0.005
|  |  |  |  user_guild_settings: 0.005
|  |  |  |  serialized_private_channels: 0.004
|  |  |  |  user_segments: 0.008
|  |  |  |  blocker_ids: 0.003
|  |  |  |  affine_user_ids: 0.02
|  |  |  |  experiments: 18.724
|  |  |  |  required_action: 0.018
|  |  |  |  authorized_ip_coro: 0.014
|  |  |  |  pending_payments: 69.498
|  |  |  |  apex_experiments: 265.215
|  |  |  |  sessions_experiments: 0.009
|  |  |  |  played_application_ids: 0.007
|  |  |  |  linked_users: 0.006
|  |  |  |  ad_personalization_toggles_disabled: 79.008
|  |  |  |  regional_feature_config: 0.019
|  |  starting_guild_connect: 0.081
|  |  lobbies_started: 0.001
|  |  presence_started: 0.251
|  |  guilds_started: 2.261
|  |  guilds_connect: 77.459
|  |  presence_connect: 2.154
|  |  connect_finished: 77.829
|  |  build_ready: 7.486
|  |  clean_ready: 0.002
|  |  optimize_ready: 8.764
|  |  split_ready: 0.253
18:06:58.549 › [GatewaySocket] Setting connection state to SESSION_ESTABLISHED
18:06:58.549 › [GatewaySocket] Updating resume url to wss://gateway-us-east1-d.discord.gg
18:06:58.620 › [Flux] Dispatching CONNECTION_OPEN
18:06:58.623 › [AuthenticationStore] handleConnectionOpen called [object Object]
18:06:58.625 › [DatabaseManager] removing database (user: 194899313405591553, database: undefined)
18:06:58.625 › [DatabaseManager] added database (194899313405591553 → null)
18:06:58.644 › [NativeDispatchUtils] Tried getting Dispatch instance before instantiated
18:06:58.657 › [Spotify] WS Connecting
18:06:58.658 › [Spotify] Added account: gregorywpower
18:06:58.705 › [OverlayRenderStore] setOverlayEnabled: not supported
18:06:59.184 › [GatewaySocket] [READY_SUPPLEMENTAL] took 2974ms
18:06:59.184 › [GatewaySocket] Setting connection state to SESSION_ESTABLISHED
18:06:59.185 › [WebVitals] CLS: 0.00 (rating: good, delta: 0.00, navigationType: navigate)
18:06:59.207 › [Spellchecker] sh is not a valid locale.
18:06:59.238 › [Spellchecker] Switching to en-US (available)
18:06:59.291 › [Spotify] WS Connected
18:06:59.399 › [Spotify] Devices updated for gregorywpower: [object Object]
18:06:59.401 › [Spotify] Profile updated for gregorywpower: isPremium = true
mainScreen.UpdaterEvents: CHECK_FOR_UPDATES UPDATE_NOT_AVAILABLE
8/11/2026, 6:07:01 PM EDT [Modules] Host is up to date.
8/11/2026, 6:07:01 PM EDT [Modules] Checking for module updates at https://discord.com/api/modules/stable/versions.json
18:07:01.297 › [OverlayKeybindExperimentManager] Experiments initializing...
8/11/2026, 6:07:01 PM EDT [Modules] No module updates available.
legacyModuleUpdater: update-check-finished
18:07:01.309 › [OverlayKeybindExperimentManager] Experiments initialized
18:07:01.313 › [libdiscore] [Cache] Set cache for key: experiments_snapshot
18:07:01.602 › [SignalHelpers.web] signalAllAcceptedCredentials [object Object]
18:07:11.310 › [libdiscore] [NETWORK] Sending GET request to https://cdn.discordapp.com/bad-domains/current_revision.txt
18:07:11.314 › [libdiscore] [NETWORK] Completed GET request to https://cdn.discordapp.com/bad-domains/current_revision.txt with status: 200
18:07:11.315 › [libdiscore] [BlockedDomainsStore] Already on latest revision 3083
18:07:11.315 › [libdiscore] [BlockedDomainsStore] Successfully fetched blocked domains
18:07:21.505 › [RTCLatencyTestManager] RTC cached ranked preferred regions are us-east,newark,atlanta,us-central,us-south
blackbox: 8/11/2026, 6:07:32 PM EDT 11 before-quit
[2026-08-11 18:07:32.998] [info] Wayland idle manager shut down
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.1.5, NixOS, 26.11 (Zokor), 26.11.20260810.2fcb964`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/v3q54nkmkyvlrqihq7gjqpmsgan83049-source`

### Notify maintainers

@Artturin @4evy @Infinidoge @jopejoe1 @Scrumplex

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/551645
