From: "fdnt7" <fdnt7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: muse-sounds-manager: aborts upon selecting custom muse sounds installation location
Date: Sun, 15 Feb 2026 07:14:52 +0000
Message-ID: <490591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/490591
X-GitHub-Login: fdnt7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

When trying to select a custom MuseSounds install location for MuseSounds Manager, the application aborts.

### Steps to reproduce

1. ```console
    $ muse-sounds-manager
    ```
2. Wait for the application window to open.
3. Navigate to "Settings" (Gear Icon) in the top-right corner.
4. Under "Installation", for "MuseSounds install location", click the drop-down. It should be selected as "Default" by default.
5. Select "Custom".

### Expected behaviour

The application should display a text input box for the user to enter a custom installation location

### Screenshots

https://github.com/user-attachments/assets/6005ff4d-fb89-46a5-967f-a538e650982f

https://github.com/user-attachments/assets/fd18f46b-a76c-4f9e-add9-b4822c239713

https://github.com/user-attachments/assets/e54c8e2f-b9d5-4a14-9a6e-28f3848d58fc

### Relevant log output
```console
2026-02-15 13:25:41.3302|INFO|Muse.Client.Linux.CoreApp|CoreApp(Headless=False)
2026-02-15 13:25:41.3352|INFO|Muse.Client.Linux.Services.SettingsService|Reloading settings...
2026-02-15 13:25:41.3352|INFO|Muse.Client.Linux.CoreApp|Attempting to set the users language to en-US using resource Muse.Client.Linux.Assets.Strings.en_US.Localizable.strings
2026-02-15 13:25:41.3359|INFO|Muse.Client.Linux.CoreApp|Setting SSL_CERT_DIR to /etc/pki/tls/certs
2026-02-15 13:25:41.3359|INFO|Muse.Client.Linux.CoreApp|Setting SSL_CERT_FILE to /etc/pki/tls/certs/ca-bundle.crt
2026-02-15 13:25:41.3359|INFO|Muse.Client.Linux.Interop.MuseHubLogging|MuseHubLogging Initialize
2026-02-15 13:25:41.3883|INFO|Muse.Client.Linux.CoreApp|InitAsync()
2026-02-15 13:25:41.3883|INFO|Muse.Client.Linux.CoreApp|DeploymentEnvironmentApi Initialize PROD
2026-02-15 13:25:41.3899|INFO|Muse.Client.Linux.CoreApp|Performing startup permission checks...
2026-02-15 13:25:41.3899|INFO|Muse.Client.Linux.Interop.MuseHubDownloader|Setting instrument download location to /home/fdl...
2026-02-15 13:25:41.3899|INFO|Muse.Client.Linux.Interop.MuseHubDownloader|MuseSounds Manager Version: 2.1.1.912
2026-02-15 13:25:41.3916|INFO|Muse.Client.Linux.Interop.MuseHubLogging|Found MuseSampler version: 0 104 9 993
2026-02-15 13:25:41.3916|INFO|Muse.Client.Linux.Interop.MuseHubDownloader|[MuseDownloaderInitialStateCallbackHandler] ID: 0013e17f-55dd-42fb-bba3-110337a64849, Name: Muse Strings, Item Type: Instrument, State: Installed, Version: 0.4.25, Is Hidden: 0
2026-02-15 13:25:41.3918|INFO|Muse.Client.Linux.Interop.MuseHubDownloader|[MuseDownloaderInitialStateCallbackHandler] ID: 3a82bdc5-b4aa-4c02-aca1-1b3d4914154a, Name: Muse Harp, Item Type: Instrument, State: Installed, Version: 0.2.7, Is Hidden: 0
2026-02-15 13:25:41.3918|INFO|Muse.Client.Linux.Interop.MuseHubDownloader|[MuseDownloaderInitialStateCallbackHandler] ID: 4fe4c30d-53d8-4980-891c-b5c1af2d29f2, Name: Muse Handbells, Item Type: Instrument, State: Installed, Version: 0.0.5, Is Hidden: 0
2026-02-15 13:25:41.3918|INFO|Muse.Client.Linux.Interop.MuseHubDownloader|[MuseDownloaderInitialStateCallbackHandler] ID: 6a0d49c3-df4b-4f86-ad8f-61c131b7428c, Name: Muse Choir, Item Type: Instrument, State: Installed, Version: 0.3.21, Is Hidden: 0
2026-02-15 13:25:41.3918|INFO|Muse.Client.Linux.Interop.MuseHubDownloader|[MuseDownloaderInitialStateCallbackHandler] ID: 90c55796-5d20-47de-ac4c-62a641b4dbed, Name: Muse Guitars Vol. 1, Item Type: Instrument, State: Installed, Version: 0.9.13, Is Hidden: 0
2026-02-15 13:25:41.3918|INFO|Muse.Client.Linux.Interop.MuseHubDownloader|[MuseDownloaderInitialStateCallbackHandler] ID: b75ca51c-8a44-455a-b378-269049aaf506, Name: Muse Music Box, Item Type: Instrument, State: Installed, Version: 1.0.0, Is Hidden: 0
2026-02-15 13:25:41.3918|INFO|Muse.Client.Linux.Interop.MuseHubDownloader|[MuseDownloaderInitialStateCallbackHandler] ID: d2e779d2-3ec9-4337-82c4-f689f7dd9581, Name: Muse Drumline, Item Type: Instrument, State: Installed, Version: 0.9.16, Is Hidden: 0
2026-02-15 13:25:41.3918|INFO|Muse.Client.Linux.Interop.MuseHubDownloader|[MuseDownloaderInitialStateCallbackHandler] ID: d6353666-c534-4c48-833e-c86f0926656f, Name: Muse Keys, Item Type: Instrument, State: Installed, Version: 0.4.15, Is Hidden: 0
2026-02-15 13:25:41.3918|INFO|Muse.Client.Linux.Interop.MuseHubDownloader|[MuseDownloaderInitialStateCallbackHandler] ID: e4a60bd8-4a44-4c5a-ad3a-3bccf48a5f64, Name: Muse Percussion, Item Type: Instrument, State: Installed, Version: 0.6.6, Is Hidden: 0
2026-02-15 13:25:41.3918|INFO|Muse.Client.Linux.Interop.MuseHubDownloader|[MuseDownloaderInitialStateCallbackHandler] ID: f2fbf84c-06da-45c9-be57-f2722d9fd363, Name: Muse Woodwinds, Item Type: Instrument, State: Installed, Version: 0.5.24, Is Hidden: 0
2026-02-15 13:25:41.3918|INFO|Muse.Client.Linux.Interop.MuseHubDownloader|[MuseDownloaderInitialStateCallbackHandler] ID: fbd15858-9185-41ed-918b-8e360a698dbe, Name: Muse Brass, Item Type: Instrument, State: Installed, Version: 0.4.5, Is Hidden: 0
2026-02-15 13:25:41.3918|INFO|Muse.Client.Linux.Interop.MuseHubDownloader|[MuseDownloaderInitialStateCallbackHandler] ID: 8428d876-f808-4524-918b-63ae5ca3c70e, Name: MuseSampler, Item Type: Application, State: Installed, Version: 0.104.9.993, Is Hidden: 1
2026-02-15 13:25:41.3918|INFO|Muse.Client.Linux.Interop.MuseHubDownloader|[MuseDownloaderInitialStateCallbackHandler] ID: ca479cc2-0fb8-4ebf-8131-dcac2bfdc485, Name: MuseSounds Manager, Item Type: Application, State: Installed, Version: 2.1.1.912, Is Hidden: 1
2026-02-15 13:25:41.3918|INFO|Muse.Client.Linux.Interop.MuseHubLogging|clearCachedKeyUponNewLogin
2026-02-15 13:25:41.4115|INFO|Muse.Client.Linux.Services.UpdateManager|Checking for updates...
2026-02-15 13:25:41.4129|INFO|Muse.Services.HttpLogger|Sending operation 'MuseSoundsLibrary' via 'GET' to 'https://customers-api.musehub.com/graphql?operationName=MuseSoundsLibrary&variables=%7B%22locale%22:%22en-US%22%7D&extensions=%7B%22persistedQuery%22:%7B%22version%22:1,%22sha256Hash%22:%227d5d750cc375122f6eeb5cdac22b968cef415d76678ca6ef5781be457ab09d37%22%7D%7D'
2026-02-15 13:25:41.4407|FATAL|Muse.Client.Linux.CoreApp|Application has encountered a fatal exception!: A Task's exception(s) were not observed either by Waiting on the Task or accessing its Exception property. As a result, the unobserved exception was rethrown by the finalizer thread. (org.freedesktop.DBus.Error.ServiceUnknown: The name com.canonical.AppMenu.Registrar was not provided by any .service files)|Tmds.DBus.Protocol.DBusException: org.freedesktop.DBus.Error.ServiceUnknown: The name com.canonical.AppMenu.Registrar was not provided by any .service files
   at Tmds.DBus.Protocol.DBusConnection.MyValueTaskSource`1.System.Threading.Tasks.Sources.IValueTaskSource.GetResult(Int16) + 0x28
   at Tmds.DBus.Protocol.DBusConnection.<CallMethodAsync>d__47.MoveNext() + 0x2de
--- End of stack trace from previous location ---
   at Tmds.DBus.Protocol.Connection.<CallMethodAsync>d__27.MoveNext() + 0x79
2026-02-15 13:25:41.9152|INFO|Muse.Services.HttpLogger|Operation 'MuseSoundsLibrary' received '200 OK' after 502.3ms
2026-02-15 13:25:41.9166|INFO|Muse.Services.HttpLogger|Sending operation 'MuseSoundsLibrary' via 'GET' to 'https://customers-api.musehub.com/graphql?operationName=MuseSoundsLibrary&variables=%7B%22locale%22:%22en-US%22%7D&extensions=%7B%22persistedQuery%22:%7B%22version%22:1,%22sha256Hash%22:%227d5d750cc375122f6eeb5cdac22b968cef415d76678ca6ef5781be457ab09d37%22%7D%7D'
2026-02-15 13:25:41.9596|INFO|Muse.Services.HttpLogger|Operation 'MuseSoundsLibrary' received '200 OK' after 42.9ms
2026-02-15 13:25:43.2879|ERROR|Muse.Client.Linux.Interop.MuseHubLogging|Failed to find any assets in hidden download info query
2026-02-15 13:28:38.6187|INFO|Muse.Client.Linux.Services.SettingsService|Reloading settings...
MuseSounds Manager has encountered a fatal exception: org.freedesktop.DBus.Error.AccessDenied: Portal operation not allowed: Unable to open /proc/25407/root
terminate called without an active exception
fish: Job 1, 'muse-sounds-manager' terminated by signal SIGABRT (Abort)
```
### Additional context

This feature was working in `1.1.0.587` (#341856), and no other versions has been tested.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.19.0, NixOS, 26.05 (Yarara), 26.05.20260213.a82ccc3`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - nixpkgs: `/nix/store/4ggd0kb8as38xa0kr730qpnsa89df0x7-source`

### Notify maintainers

@sarunint

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/490591
