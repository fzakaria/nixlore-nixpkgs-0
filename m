From: "XDuskAshes" <XDuskAshes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vencord: Cannot do anything
Date: Fri, 12 Jun 2026 14:45:53 +0000
Message-ID: <531051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/531051
X-GitHub-Login: XDuskAshes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

When using Discord with the `withVencord` override set to `true`, Discord cannot be interacted with.

### Steps to reproduce

Set up a NixOS module with the `withVencord` override on `true`, rebuild, and try running Discord.

### Expected behaviour

Discord can be interacted with.

### Screenshots

_No response_

### Relevant log output
```console
~ ><> discord
[Nix] Disabling updates already done
[Vencord] Starting up...
[Vencord] Loading original Discord app.asar
Discord 1.0.141
Gtk-Message: 10:44:17.722: Failed to load module "colorreload-gtk-module"
App ready
(node:52773) [DEP0040] DeprecationWarning: The `punycode` module is deprecated. Please use a userland alternative instead.
(Use `discord --trace-deprecation ...` to show where the warning was created)
Starting app.
Starting updater.
6/12/2026, 10:44:17 AM EDT [Modules] Modules initializing
6/12/2026, 10:44:17 AM EDT [Modules] Distribution: remote
6/12/2026, 10:44:17 AM EDT [Modules] Host updates: disabled
6/12/2026, 10:44:17 AM EDT [Modules] Module updates: disabled
6/12/2026, 10:44:17 AM EDT [Modules] Module install path: /home/dusk/.config/discord/1.0.141/modules
6/12/2026, 10:44:17 AM EDT [Modules] Module installed file path: /home/dusk/.config/discord/1.0.141/modules/installed.json
6/12/2026, 10:44:17 AM EDT [Modules] Module download path: /home/dusk/.config/discord/1.0.141/modules/pending
splashScreen.initSplash(false)
blackbox: 6/12/2026, 10:44:17 AM EDT 0 

----------------------------------------------
blackbox: 6/12/2026, 10:44:17 AM EDT 1 Discord starting: {"releaseChannel":"stable","sentryDist":"stable-linux-x64","sentryRelease":"discord-desktop-195d6792dfb9fdaa1380c959f2f57f6cb46518bf","version":"1.0.141","disableUpdater":false}, modulepath: /home/dusk/.config/discord/module_data
blackbox: 6/12/2026, 10:44:17 AM EDT 2 ✅ webContents.created web1 ""
blackbox: 6/12/2026, 10:44:17 AM EDT 3 ✅ window.created win1 "discord"
(electron) 'console-message' arguments are deprecated and will be removed. Please use Event<WebContentsConsoleMessageEventParams> object instead.
10:44:18.044 › splashScreenPreload: signalReady
splashScreen: SPLASH_SCREEN_READY
splashScreen.webContentsSend: SPLASH_SCREEN_QUOTE SPLASH_SCREEN_QUOTE [ 'Hold Tight — Loading Discord' ]
6/12/2026, 10:44:18 AM EDT [Modules] No updates to install
splashScreen: no-pending-updates
6/12/2026, 10:44:18 AM EDT [Modules] Host is up to date.
splashScreen: checking-for-updates
splashScreen.updateSplashState checking-for-updates checking-for-updates {}
splashScreen.webContentsSend: SPLASH_UPDATE_STATE SPLASH_UPDATE_STATE [ { status: 'checking-for-updates' } ]
splashScreen: update-check-finished true 0 false
splashScreen.launchMainWindow: false
Optional module ./ElectronTestRpc was not included.
Clearing GPU cache...
splashScreen.updateSplashState launching launching {}
splashScreen.webContentsSend: SPLASH_UPDATE_STATE SPLASH_UPDATE_STATE [ { status: 'launching' } ]
blackbox: 6/12/2026, 10:44:18 AM EDT 4 ✅ webContents.created web2 ""
10:44:18.083 › splashScreenPreload: onStateUpdate: {"status":"checking-for-updates"}
10:44:18.083 › splashScreenPreload: onStateUpdate: {"status":"launching"}
Clearing code cache...
blackbox: 6/12/2026, 10:44:18 AM EDT 5 ✅ window.created win2 "Discord"
[52773:0612/104418.108835:ERROR:content/browser/browser_main_loop.cc:278] Gtk: gtk_widget_get_scale_factor: assertion 'GTK_IS_WIDGET (widget)' failed
blackbox: 6/12/2026, 10:44:18 AM EDT 6 ✅ webContents.did-finish-load web1
[ConnectivityTester 03668a] Sending DNS query: idt-03668a-mqb1f04f.loc-en-us.chk-webapp.res-ok.dur-0.v1.dc-telemetry.net
10:44:18.607 ›  Vencord %c %c PluginManager  background: #a6d189; color: black; font-weight: bold; border-radius: 5px;  background: #a6d189; color: black; font-weight: bold; border-radius: 5px; Starting plugins (stage Init)
10:44:18.608 ›  Vencord %c %c PluginManager  background: #a6d189; color: black; font-weight: bold; border-radius: 5px;  background: #a6d189; color: black; font-weight: bold; border-radius: 5px; Starting plugin NoTrack
10:44:18.953 › [FAST CONNECT] wss://gateway.discord.gg/?encoding=etf&v=9&compress=zstd-stream, encoding: etf, version: 9
10:44:19.039 ›  Vencord %c %c NoTrack  background: #a6d189; color: black; font-weight: bold; border-radius: 5px;  background: #8caaee; color: black; font-weight: bold; border-radius: 5px; Disabling Sentry by erroring its WebpackInstance
10:44:19.040 › Uncaught Error: Sentry successfully disabled
10:44:19.058 ›  Vencord %c %c WebpackPatcher  background: #a6d189; color: black; font-weight: bold; border-radius: 5px;  background: #8caaee; color: black; font-weight: bold; border-radius: 5px; Main WebpackInstance found in web.c15e47a2f6e8fddd.js, initializing internal references to WebpackRequire
10:44:19.059 ›  Vencord %c %c WebpackPatcher  background: #a6d189; color: black; font-weight: bold; border-radius: 5px;  background: #8caaee; color: black; font-weight: bold; border-radius: 5px; Found Webpack module factories in web.c15e47a2f6e8fddd.js
10:44:19.081 ›  Vencord %c %c PluginManager  background: #a6d189; color: black; font-weight: bold; border-radius: 5px;  background: #a6d189; color: black; font-weight: bold; border-radius: 5px; Starting plugins (stage DOMContentLoaded)
Error: net::ERR_FILE_NOT_FOUND
    at SimpleURLLoaderWrapper.<anonymous> (node:electron/js2c/browser_init:2:123921)
    at SimpleURLLoaderWrapper.emit (node:events:519:28)
    at SimpleURLLoaderWrapper.emit (node:domain:489:12)
Error: net::ERR_FILE_NOT_FOUND
    at SimpleURLLoaderWrapper.<anonymous> (node:electron/js2c/browser_init:2:123921)
    at SimpleURLLoaderWrapper.emit (node:events:519:28)
    at SimpleURLLoaderWrapper.emit (node:domain:489:12)
10:44:19.109 › [FAST CONNECT] sending identify
10:44:19.125 › [libdiscore] [experiment_manager] Loaded experiments from cache
10:44:19.134 › [libdiscore] [BlockedDomainsStore] Deserialized 43377 hashes, revision 2967
10:44:19.255 ›  Vencord %c %c PluginManager  background: #eebebe; color: black; font-weight: bold; border-radius: 5px;  background: #a6d189; color: black; font-weight: bold; border-radius: 5px; Subscribing to flux events of plugin NoTrack
10:44:19.255 ›  Vencord %c %c PluginManager  background: #eebebe; color: black; font-weight: bold; border-radius: 5px;  background: #a6d189; color: black; font-weight: bold; border-radius: 5px; Subscribing to flux events of plugin SupportHelper
10:44:19.255 ›  Vencord %c %c PluginManager  background: #eebebe; color: black; font-weight: bold; border-radius: 5px;  background: #a6d189; color: black; font-weight: bold; border-radius: 5px; Subscribing to flux events of plugin PinDMs
10:44:19.256 ›  Vencord %c %c PluginManager  background: #eebebe; color: black; font-weight: bold; border-radius: 5px;  background: #a6d189; color: black; font-weight: bold; border-radius: 5px; Subscribing to flux events of plugin RelationshipNotifier
10:44:19.557 › Initializing voice engine with audio subsystem: standard
[2026-06-12 10:44:19.627] [info] Wayland idle manager initialized successfully
Error: net::ERR_FILE_NOT_FOUND
    at SimpleURLLoaderWrapper.<anonymous> (node:electron/js2c/browser_init:2:123921)
    at SimpleURLLoaderWrapper.emit (node:events:519:28)
    at SimpleURLLoaderWrapper.emit (node:domain:489:12)
Error: net::ERR_FILE_NOT_FOUND
    at SimpleURLLoaderWrapper.<anonymous> (node:electron/js2c/browser_init:2:123921)
    at SimpleURLLoaderWrapper.emit (node:events:519:28)
    at SimpleURLLoaderWrapper.emit (node:domain:489:12)
10:44:19.824 › [DatabaseManager] active user changed (now: 1011747409526796428, was: null, was: undefined)
legacyModuleUpdater: installed-module discord_krisp 1 1 true
legacyModuleUpdater: installed-module discord_game_utils 1 1 true
10:44:19.947 › [default] [BUILD INFO] Release Channel: stable, Build Number: 561257, Version Hash: e0c86bdd562242f6b872d183796cd5571361bdd2
10:44:19.988 › [CloudSyncUtils] CloudSync is not supported on this platform
legacyModuleUpdater: installed-module discord_rpc 1 1 true
10:44:20.299 › [default] [NATIVE INFO] host 1.0.141, modules: discord_cloudsync: 1, discord_desktop_core: 1, discord_dispatch: 1, discord_erlpack: 1, discord_game_utils: 1, discord_krisp: 1, discord_modules: 1, discord_rpc: 1, discord_spellcheck: 1, discord_utils: 1, discord_voice: 1, discord_zstd: 1, build: null
mainScreen.UpdaterEvents: UPDATER_HISTORY_QUERY_AND_TRUNCATE
ipcMain.on(IPCEvents.APP_ASYNC_INDEX_TSX_LOADED) false false
splashScreen.pageReady
10:44:20.304 › [libdiscore] The answer for life the universe and everything is: 42
10:44:20.363 › [Spellchecker] sh is not a valid locale.
Main process startup timing:
|  index-init:                                     160.16
|  index-init-duration:                            202.41 (42.25)
|  bootstrap-gpuflags:                             200.72
|  bootstrap-gpuflags-duration:                    204.16 (3.44)
|  bootstrap-startapp:                             291.58
|  bootstrap-startupdate:                          293.28
|  bootstrap-startupdate-duration:                 561.78 (268.50)
|  splash-window-launch:                           311.11
|  splash-window-loadurl-duration:                 338.49 (27.38)
|  splash-window-duration:                         2914.11 (2603.00)
|  splash-screen-ready:                            557.57
|  splash-update-complete:                         561.57
|  splash-launch-mainwindow:                       561.65
|  bootstrap-coremodule-startup:                   561.81
|  bootstrap-coremodule-startup-duration:          591.01 (29.20)
|  coremodule-index-startup:                       570.00
|  coremodule-index-startup-duration:              590.99 (20.99)
|  mainscreen-launch-window:                       586.13
|  mainscreen-launch-window-duration:              618.38 (32.25)
|  mainscreen-launch-window-misc-setup:            609.38
|  mainscreen-launch-window-misc-setup-duration:   611.56 (2.18)
|  mainscreen-loadmainpage:                        612.08
|  mainscreen-loadmainpage-duration:               2809.39 (2197.31)
|  splash-destroy-splashwindow:                    2813.25
|  bootstrap-coremodule-show-mainwin:              2813.40
blackbox: 6/12/2026, 10:44:20 AM EDT 7 window.close win1
mainScreen.UpdaterEvents: UPDATER_HISTORY_QUERY_AND_TRUNCATE
mainScreen.UpdaterEvents: UPDATER_HISTORY_QUERY_AND_TRUNCATE
mainScreen.UpdaterEvents: UPDATER_HISTORY_QUERY_AND_TRUNCATE
blackbox: 6/12/2026, 10:44:20 AM EDT 8 webContents.destroyed web1
blackbox: 6/12/2026, 10:44:20 AM EDT 9 window.closed win1
10:44:20.440 › [MediaEngineStore] OpenH264 is ready [object Object]
10:44:20.444 › [Spellchecker] Switching to en-US (available)
10:44:20.787 › [MediaEngineStore] Failed to load Krisp module: Failed to setup Krisp module, error code: -3
10:44:20.788 › [AVError] AV error reported: noise-canceller-error {"underlyingError":"NoiseCancellerError.KRISP_INIT_ERROR_UNSIGNED"}
10:44:21.024 › [RPCServer:WSS] Starting on 6463
10:44:21.026 › [RPCServer:IPC] Starting on /run/user/1000/discord-ipc-0
10:44:21.089 › [ConnectionStore] Socket is reconnecting because of starting new session
10:44:21.089 › [GatewaySocket] .connect() called, new state is WILL_RECONNECT
10:44:21.089 › [GatewaySocket] Setting connection state to WILL_RECONNECT
10:44:21.089 › [GatewaySocket] Setting connection state to CONNECTING
10:44:21.089 › [GatewaySocket] [CONNECT] wss://gateway.discord.gg, encoding: etf, version: 9, compression: zstd-stream
10:44:21.090 › [GatewaySocket] [FAST CONNECT] successfully took over websocket, state: [object Object]
10:44:21.090 › [GatewaySocket] [CONNECTED] wss://gateway.discord.gg/?encoding=etf&v=9&compress=zstd-stream in 0 ms
10:44:21.090 › [ConnectionStore] handleIdentify called [object Object]
10:44:21.090 › [GatewaySocket] Setting connection state to IDENTIFYING
10:44:21.090 › [GatewaySocket] [IDENTIFY, fast-connect]
10:44:21.090 › [GatewaySocket] [HELLO] via 
gateway-prd-arm-us-east1-d-q2f4: 0, heartbeat interval: 41250, took 1 ms
10:44:21.159 › [MediaEngineStore] OpenH264 cleanup [object Object]
10:44:22.573 › [GatewaySocket] [READY] took 1484ms, as a1d5d782c0309ff65a607c204ddbabed
10:44:22.573 › [GatewaySocket] 
gateway-prd-arm-us-east1-d-q2f4: 836.962
|  id_created: 0.762
|  session_lookup_time: 1.312
|  session_lookup_finished: 0.011
|  sessions-prd-gcp-us-east1-d-90: 765.806
|  |  start_session: 483.341
|  |  |  prd-rpc-6dd9865d5f-6wrfv: 239.785
|  |  |  |  get_user: 8.567
|  |  |  |  get_guilds: 37.579
|  |  |  |  user_settings_proto: 0.072
|  |  |  |  relationships: 93.035
|  |  |  |  game_relationships: 0.022
|  |  |  |  friend_suggestion: 0.048
|  |  |  |  connections: 0.268
|  |  |  |  serialized_read_states: 0.021
|  |  |  |  send_scheduled_deletion_message: 0.015
|  |  |  |  sanitize_premium_perks: 0.015
|  |  |  |  read_repair_premium_perks: 0.013
|  |  |  |  guild_join_requests: 0.013
|  |  |  |  user_guild_settings: 0.02
|  |  |  |  serialized_private_channels: 0.017
|  |  |  |  user_segments: 0.018
|  |  |  |  blocker_ids: 0.014
|  |  |  |  affine_user_ids: 0.04
|  |  |  |  experiments: 7.79
|  |  |  |  required_action: 0.032
|  |  |  |  authorized_ip_coro: 0.02
|  |  |  |  pending_payments: 5.571
|  |  |  |  apex_experiments: 98.156
|  |  |  |  sessions_experiments: 0.016
|  |  |  |  played_application_ids: 0.012
|  |  |  |  linked_users: 0.014
|  |  |  |  ad_personalization_toggles_disabled: 0.012
|  |  |  |  regional_feature_config: 0.02
|  |  starting_guild_connect: 0.111
|  |  presence_started: 1.051
|  |  guilds_started: 3.724
|  |  lobbies_started: 0.001
|  |  guilds_connect: 240.732
|  |  presence_connect: 0.003
|  |  connect_finished: 241.984
|  |  build_ready: 33.968
|  |  clean_ready: 0.001
|  |  optimize_ready: 1.485
|  |  split_ready: 0.138
10:44:22.574 › [GatewaySocket] Setting connection state to SESSION_ESTABLISHED
10:44:22.574 › [GatewaySocket] Updating resume url to wss://gateway-us-east1-d.discord.gg
10:44:22.778 › [Flux] Dispatching CONNECTION_OPEN
10:44:22.782 › [AuthenticationStore] handleConnectionOpen called [object Object]
10:44:22.786 › [DatabaseManager] removing database (user: 1011747409526796428, database: undefined)
10:44:22.786 › [DatabaseManager] added database (1011747409526796428 → null)
10:44:22.826 › [NativeDispatchUtils] Tried getting Dispatch instance before instantiated
10:44:22.858 › [Spotify] WS Connecting
10:44:22.859 › [Spotify] Added account: 31fskgchcowtzpoglbgnjachmw34
10:44:23.080 › [MessageActionCreators] Fetching messages for 967119184209264790 between undefined and undefined. jump={"jumpType":"ANIMATED"}
10:44:23.081 › [Flux] Slow dispatch on CONNECTION_OPEN: 303.4000000001397ms
10:44:23.089 › [OverlayRenderStore] setOverlayEnabled: not supported
10:44:23.105 ›  Vencord %c %c PluginManager  background: #a6d189; color: black; font-weight: bold; border-radius: 5px;  background: #a6d189; color: black; font-weight: bold; border-radius: 5px; Starting plugins (stage WebpackReady)
10:44:23.105 ›  Vencord %c %c PluginManager  background: #a6d189; color: black; font-weight: bold; border-radius: 5px;  background: #a6d189; color: black; font-weight: bold; border-radius: 5px; Starting plugin BadgeAPI
10:44:23.106 ›  Vencord %c %c PluginManager  background: #eebebe; color: black; font-weight: bold; border-radius: 5px;  background: #a6d189; color: black; font-weight: bold; border-radius: 5px; Registering commands of plugin SupportHelper
10:44:23.106 ›  Vencord %c %c PluginManager  background: #a6d189; color: black; font-weight: bold; border-radius: 5px;  background: #a6d189; color: black; font-weight: bold; border-radius: 5px; Starting plugin ClearURLs
10:44:23.107 ›  Vencord %c %c PluginManager  background: #a6d189; color: black; font-weight: bold; border-radius: 5px;  background: #a6d189; color: black; font-weight: bold; border-radius: 5px; Starting plugin MessageClickActions
10:44:23.107 ›  Vencord %c %c PluginManager  background: #eebebe; color: black; font-weight: bold; border-radius: 5px;  background: #a6d189; color: black; font-weight: bold; border-radius: 5px; Registering commands of plugin petpet
10:44:23.108 ›  Vencord %c %c PluginManager  background: #a6d189; color: black; font-weight: bold; border-radius: 5px;  background: #a6d189; color: black; font-weight: bold; border-radius: 5px; Starting plugin PinDMs
10:44:23.108 ›  Vencord %c %c PluginManager  background: #eebebe; color: black; font-weight: bold; border-radius: 5px;  background: #a6d189; color: black; font-weight: bold; border-radius: 5px; Adding context menus patches of plugin PinDMs
10:44:23.108 ›  Vencord %c %c PluginManager  background: #a6d189; color: black; font-weight: bold; border-radius: 5px;  background: #a6d189; color: black; font-weight: bold; border-radius: 5px; Starting plugin RelationshipNotifier
[52773:0612/104423.539028:ERROR:content/browser/browser_main_loop.cc:278] Gtk: gtk_widget_get_scale_factor: assertion 'GTK_IS_WIDGET (widget)' failed
10:44:24.068 › [GatewaySocket] [READY_SUPPLEMENTAL] took 2979ms
10:44:24.068 › [GatewaySocket] Setting connection state to SESSION_ESTABLISHED
10:44:24.194 › [MessageActionCreators] Fetched 11 messages for 967119184209264790 isBefore:false isAfter:false
10:44:24.205 › [ChannelMessages] loadComplete: resetting state for channelId=967119184209264790, sending.length=0
10:44:24.371 › [RPCServer:IPC] Socket Close: 4 unknown (active: 0)
10:44:24.642 › [Spotify] WS Connected
blackbox: 6/12/2026, 10:44:24 AM EDT 10 ✅ webContents.did-finish-load web2
10:44:24.757 › [Spotify] Devices updated for 31fskgchcowtzpoglbgnjachmw34: 
10:44:24.774 › [Spotify] Profile updated for 31fskgchcowtzpoglbgnjachmw34: isPremium = false
mainScreen.UpdaterEvents: CHECK_FOR_UPDATES UPDATE_NOT_AVAILABLE
10:44:26.335 › [OverlayKeybindExperimentManager] Experiments initializing...
10:44:26.394 › [OverlayKeybindExperimentManager] Experiments initialized
10:44:26.399 › [libdiscore] [Cache] Set cache for key: experiments_snapshot
10:44:26.446 › [SignalHelpers.web] signalAllAcceptedCredentials [object Object]
10:44:29.141 › [RPCServer:IPC] Socket Close: 7 unknown (active: 0)
blackbox: 6/12/2026, 10:44:33 AM EDT 11 window.close win2
blackbox: 6/12/2026, 10:44:33 AM EDT 12 before-quit
blackbox: 6/12/2026, 10:44:33 AM EDT 13 window.close win2
blackbox: 6/12/2026, 10:44:33 AM EDT 14 webContents.destroyed web2
blackbox: 6/12/2026, 10:44:33 AM EDT 15 window.closed win2
[2026-06-12 10:44:33.609] [info] Wayland idle manager shut down
[52773:0612/104433.612331:ERROR:ui/events/platform/wayland/wayland_event_watcher.cc:47] libwayland: warning: queue 0x24a400b2a200 destroyed while proxies still attached:

[52773:0612/104433.612396:ERROR:ui/events/platform/wayland/wayland_event_watcher.cc:47] libwayland:   wl_shm_pool#55 still attached
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.0.10-zen1, NixOS, 26.11 (Zokor), 26.11.20260610.9ae611a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - nixpkgs: `/nix/store/gw7fxaw8z5szcqlzyzcnrshzi60zj664-source`

### Notify maintainers

@FlameFlag @FlafyDev @Gliczy @NotAShelf @Scrumplex @ryand56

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
GitHub: https://github.com/NixOS/nixpkgs/issues/531051
