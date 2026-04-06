From: "ispublic" <ispublic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: knossosnet: Failure to Launch FSO AppImage on x86_64 NixOS
Date: Mon, 06 Apr 2026 01:27:28 +0000
Message-ID: <507134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/507134
X-GitHub-Login: ispublic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

Fresh install of knossosnet on a NixOS device. Trying to launch FSO fails, yielding an error relating to permissions around AppImage. 

I have asked for (and received) support on both the NixOS discord and the Hardlight Productions discord. My understanding is that the package should work as installed and that any necessary components I may be missing should be installed as part of the package. I'll happily take my lumps if I'm mistaken so.

### Steps to reproduce

1. Install knossosnet via home manager
2. Follow setup wizard to import FS2 data
3. Attempt to launch FS2 (or any other mod)
4. Get AppImage permissions error (provided in log output below)

### Expected behaviour

I suppose FSO is supposed to launch with the correct arguments.

### Screenshots

_No response_

### Relevant log output

```console
06/04/2026 02:19:29 - *Information* : (Knossos.StartUp()) === KnossosNET v1.3.3 Start ===
06/04/2026 02:19:29 - *Information* : (GlobalSettings.Load()) Global settings have been loaded
06/04/2026 02:19:29 - *Information* : (Knossos.StartUp()) The selected decompressor type is set to Auto
06/04/2026 02:19:29 - *Information* : (Knossos.CheckKnetUpdates()) Launcher update: v1.3.4 is available, but it was skipped because it is on the ignore list.
06/04/2026 02:19:29 - *Information* : (ModSettings.Load()) Mod settings have been loaded from /home/is/Games/Knossos/FS2/GOTYMissions-1.0.3//mod_settings.json
06/04/2026 02:19:29 - *Information* : (ModSettings.Load()) Mod settings have been loaded from /home/is/Games/Knossos/FS2/fsport-3.7.3//mod_settings.json
06/04/2026 02:19:30 - *Information* : (ModSettings.Load()) Mod settings have been loaded from /home/is/Games/Knossos/FS2/fsport-1.0.0//mod_settings.json
06/04/2026 02:19:30 - *Information* : (ModCardViewModel.AddModVersion()) Adding additional version for mod id: fsport -> fsport-1.0.0
06/04/2026 02:19:30 - *Information* : (ModSettings.Load()) Mod settings have been loaded from /home/is/Games/Knossos/FS2/fs2b-1.1.0//mod_settings.json
06/04/2026 02:19:30 - *Information* : (ModSettings.Load()) Mod settings have been loaded from /home/is/Games/Knossos/FS2/fsport-mediavps-3.7.2//mod_settings.json
06/04/2026 02:19:30 - *Information* : (ModSettings.Load()) Mod settings have been loaded from /home/is/Games/Knossos/FS2/MVPS-3.7.2//mod_settings.json
06/04/2026 02:19:30 - *Information* : (ModSettings.Load()) Mod settings have been loaded from /home/is/Games/Knossos/FS2/NTF_Ship_Textures-2.1.2//mod_settings.json
06/04/2026 02:19:30 - *Information* : (ModSettings.Load()) Mod settings have been loaded from /home/is/Games/Knossos/FS2/jds-hdgenradaricons-1.0.0//mod_settings.json
06/04/2026 02:19:30 - *Information* : (ModSettings.Load()) Mod settings have been loaded from /home/is/Games/Knossos/FS2/MjnMHs-1.7.3//mod_settings.json
06/04/2026 02:19:30 - *Information* : (ModSettings.Load()) Mod settings have been loaded from /home/is/Games/Knossos/FS2//mod_settings.json
06/04/2026 02:19:30 - *Information* : (Knossos.FolderSearchRecursive) Found FS2 Root Pack!
06/04/2026 02:19:30 - *Information* : (Knossos.LoadBasePath()) Loaded: 10 installed mods or tcs and 1 engine builds.
06/04/2026 02:19:30 - *Information* : (FsoBuild.GetFlags()) Getting FSO Flags from file: /home/is/Games/Knossos/bin/FSO-25.0.0/linux/fs2_open_25_0_0_x64_SSE2.AppImage
06/04/2026 02:19:30 - *Error* : (FsoBuild.GetFlags()) An error occurred trying to start process '/home/is/Games/Knossos/bin/FSO-25.0.0/linux/fs2_open_25_0_0_x64_SSE2.AppImage' with working directory '/home/is/Games/Knossos/bin/FSO-25.0.0/'. Permission denied
06/04/2026 02:19:30 - *Error* : (FSO EXE OUTPUT ) 
06/04/2026 02:19:30 - *Warning* : (GlobalSettingsViewModel.GetFlagData()) Unable to find a valid build to get flag data for global settings.
06/04/2026 02:19:30 - *Information* : (Nebula.Constructor()) Nebula settings have been loaded
06/04/2026 02:19:30 - *Information* : (KnUtils.GetUrlFileEtag()) Getting https://fsnebula.org/storage/repo_minimal.json etag.
06/04/2026 02:19:30 - *Information* : (KnUtils.GetUrlFileEtag()) repo_minimal.json etag: 69d20cc3-fbd55
06/04/2026 02:19:30 - *Information* : (Nebula.Trinity()) repo_minimal.json is up to date!
06/04/2026 02:19:30 - *Information* : (Nebula.InitialRepoLoad()) Loaded: 3350 repo entries. Engine builds: 1802, Mods: 296, TCs: 278.
06/04/2026 02:19:30 - *Information* : (Nebula.Trinity()) ModTags has loaded: 376 filters (13 unique) and 86 mod tags.
06/04/2026 02:19:30 - *Information* : (Knossos.AutoUpdateBuilds()) Checking for new stable FSO builds.
06/04/2026 02:19:34 - *Information* : (Knossos.PlayMod()) Launching Mod: FS2
06/04/2026 02:19:34 - *Information* : (Knossos.PlayMod()) Used working folder : /home/is/Games/Knossos/FS2/
06/04/2026 02:19:34 - *Information* : (Knossos.PlayMod()) Used FSO build : 25.0.0
06/04/2026 02:19:35 - *Information* : (Knossos.PlayMod()) Used cmdLine : -parse_cmdline_only -aa -aa_preset 3 -soft_particles -fullscreen_window
06/04/2026 02:19:35 - *Error* : (FsoBuild.RunFSO()) An error occurred trying to start process '/home/is/Games/Knossos/bin/FSO-25.0.0/linux/fs2_open_25_0_0_x64_SSE2.AppImage' with working directory '/home/is/Games/Knossos/FS2/'. Permission denied
06/04/2026 02:19:35 - *Error* : (Knossos.PlayMod()) System.ComponentModel.Win32Exception (13): An error occurred trying to start process '/home/is/Games/Knossos/bin/FSO-25.0.0/linux/fs2_open_25_0_0_x64_SSE2.AppImage' with working directory '/home/is/Games/Knossos/FS2/'. Permission denied
   at System.Diagnostics.Process.ForkAndExecProcess(ProcessStartInfo startInfo, String resolvedFilename, String[] argv, String[] envp, String cwd, Boolean setCredentials, UInt32 userId, UInt32 groupId, UInt32[] groups, Int32& stdinFd, Int32& stdoutFd, Int32& stderrFd, Boolean usesTerminal, Boolean throwOnNoExec)
   at System.Diagnostics.Process.StartCore(ProcessStartInfo startInfo)
   at Knossos.NET.Models.FsoBuild.RunFSO(FsoExecType executableType, String cmdline, String workingFolder, Boolean waitForExit) in /build/source/Knossos.NET/Classes/FsoBuild.cs:line 301
```

### Additional context

On advice from Hardlight, I enabled appimage in my configuration.nix, as follows. This did not resolve my issue:

`
  #for FSO
  programs.appimage.enable = true;
  programs.appimage.binfmt = true;
  programs.appimage.package = pkgs.appimage-run.override { extraPkgs = pkgs: [
    pkgs.openal
`

I fully appreciate that I might have installed the package wrongly, but I think I've done everything I can to make sure I've done it right.

### System metadata

[is@nixos:~/.nixos]$ nix-shell -p nix-info --run "nix-info -m"
fetching path input 'path:/nix/store/xaknai40sz4yyy5658prwrwmfycj4xvm-source'
 - system: `"x86_64-linux"`
 - host os: `Linux 6.19.6, NixOS, 26.05 (Yarara), 26.05.20260401.6201e20`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.94.1
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/is/.config/nix/nix.conf:/nix/store/zm5kp3ci2gc37myard86scpw97yx2nxv-baloo-6.23.0/etc/xdg/nix/nix.conf:/nix/store/pm8s1y90bmp72xvrsy3s0jkpwnsakfzf-plasma-workspace-6.6.2/etc/xdg/nix/nix.conf:/nix/store/766qvs16yd7dsjszz74sh0pscqlp3wf7-kglobalacceld-6.6.2/etc/xdg/nix/nix.conf:/home/is/.config/kdedefaults/nix/nix.conf:/home/is/.config/kdedefaults/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/is/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/is/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/is/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/yhxr3nnfw197ghny11zj96d2yysdxc6p-lix-2.94.1/share`
 - channels(root): `"nixos, nixos-hardware"`
 - nixpkgs: `/nix/store/xaknai40sz4yyy5658prwrwmfycj4xvm-source`


### Notify maintainers

@cdombroski 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/507134
