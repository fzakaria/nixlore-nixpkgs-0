From: "Karrfy" <Karrfy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: protontricks: can't install visual C++ runtime libraries
Date: Mon, 12 Jan 2026 21:25:25 +0000
Message-ID: <479497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/479497
X-GitHub-Login: Karrfy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

Can't install vcrun2022 (visual C++ runtime libraries) using protontricks. Both over the protontweaks ui and commands.

### Steps to reproduce

1. Install protontricks over nixpkgs-unstable.
2. Use `protontricks <gameId> vcrun2022` to install the Visual C++ Redistributable.
3. Application for installing vcrun opens, but without any graphical interface. When closed in the taskbar, the ui changes to two buttons (without text) where the left one quits the application and the right one returns to the previous state.

### Expected behaviour

The installer opens and the runtime libraries can be installed.

### Screenshots

https://github.com/user-attachments/assets/085f3432-c5bf-4f9d-82e0-4462d8311633

https://github.com/user-attachments/assets/329edb55-195c-48bb-872f-267aebf3eaf7

### Relevant log output
```console
Executing cabextract -q --directory=/home/karfy/.local/share/Steam/steamapps/compatdata/1091500/pfx/dosdevices/c:/windows/temp/win32 /home/karfy/.cache/winetricks/vcrun2022/vc_redist.x86.exe -F a10
Executing cabextract -q --directory=/home/karfy/.local/share/Steam/steamapps/compatdata/1091500/pfx/dosdevices/c:/windows/syswow64 /home/karfy/.local/share/Steam/steamapps/compatdata/1091500/pfx/dosdevices/c:/windows/temp/win32/a10 -F msvcp140.dll
/home/karfy/.local/share/Steam/steamapps/compatdata/1091500/pfx/dosdevices/c:/windows/temp/win32/a10: WARNING; possible 10368 extra bytes at end of file.
Executing cd /home/karfy/.cache/winetricks/vcrun2022
Executing /home/karfy/.cache/protontricks/proton/GE-Proton/bin/wine vc_redist.x86.exe
fsync: up and running.
002c:fixme:winediag:loader_init wine-staging 10.0 is a testing version containing experimental patches.
002c:fixme:winediag:loader_init Please mention your exact version when filing bug reports on winehq.org.
0040:fixme:ntoskrnl:driver_stub 0000000000249AC0 L"\\Registry\\Machine\\System\\CurrentControlSet\\Services\\pci" stub!
0040:fixme:ntoskrnl:driver_stub 000000000024A790 L"\\Registry\\Machine\\System\\CurrentControlSet\\Services\\hidusb" stub!
0040:fixme:ntoskrnl:driver_stub 000000000024A960 L"\\Registry\\Machine\\System\\CurrentControlSet\\Services\\Disk" stub!
0050:fixme:ntoskrnl:kernel_object_from_handle No constructor for type L"Token"
0098:fixme:ntoskrnl:driver_stub 0000000000249AC0 L"\\Registry\\Machine\\System\\CurrentControlSet\\Services\\pci" stub!
0098:fixme:ntoskrnl:driver_stub 000000000024A790 L"\\Registry\\Machine\\System\\CurrentControlSet\\Services\\hidusb" stub!
0098:fixme:ntoskrnl:driver_stub 000000000024A960 L"\\Registry\\Machine\\System\\CurrentControlSet\\Services\\Disk" stub!
00a4:fixme:ntoskrnl:kernel_object_from_handle No constructor for type L"Token"
00cc:fixme:winebth:pdo_pnp Unhandled minor function IRP_MN_QUERY_DEVICE_TEXT.
Wine cannot find the FreeType font library.  To enable Wine to
use TrueType fonts please install a version of FreeType greater than
or equal to 2.0.5.
http://www.freetype.org
0024:fixme:heap:RtlSetHeapInformation HEAP_INFORMATION_CLASS 1 not implemented!
0118:fixme:oleacc:find_class_data unhandled window class: L"#32769"
0118:fixme:uiautomation:uia_get_providers_for_hwnd Override provider callback currently unimplemented.
0118:fixme:uiautomation:default_uia_provider_callback Default ProviderType_NonClientArea provider unimplemented.
0118:fixme:oleacc:find_class_data unhandled window class: L"#32769"
0024:err:ver:GetFileVersionInfoSizeExW HACK: not exposing version info.
0118:fixme:uiautomation:base_hwnd_fragment_get_FragmentRoot 00000000007D4828, 000000000021F9A0: stub!
0118:fixme:uiautomation:base_hwnd_fragment_GetEmbeddedFragmentRoots 00000000007D4828, 000000000021F9B0: stub!
0024:fixme:advapi:DecryptFileW (L"C:\\users\\steamuser\\AppData\\Local\\Temp\\{2DE4DF0C-7C4F-4102-A4B2-994527627B8F}\\", 00000000): stub
Wine cannot find the FreeType font library.  To enable Wine to
use TrueType fonts please install a version of FreeType greater than
or equal to 2.0.5.
http://www.freetype.org
0134:fixme:heap:RtlSetHeapInformation HEAP_INFORMATION_CLASS 1 not implemented!
0134:err:ver:GetFileVersionInfoSizeExW HACK: not exposing version info.
0134:fixme:advapi:DecryptFileW (L"C:\\users\\steamuser\\AppData\\Local\\Temp\\{D4CEFFAE-3099-4437-93F8-010ACFE33DD3}\\", 00000000): stub
0124:fixme:uiautomation:msaa_provider_GetPatternProvider Unimplemented patternId 10002
0124:fixme:uiautomation:base_hwnd_provider_GetPatternProvider 000000000083B3A0, 10002, 000000000182F8A0: stub
0050:fixme:ntoskrnl:kernel_object_from_handle No constructor for type L"Token"
0148:fixme:shell:SHAutoComplete stub
0148:err:syslink:SYSLINK_SetFont Failed to create link font!
0148:err:syslink:SYSLINK_SetFont Failed to create link font!
0134:err:ver:GetFileVersionInfoSizeExW HACK: not exposing version info.
0124:fixme:oleacc:Window_get_accState (00000000007FBCA0)->(000000000182FB20 {VT_I4: 0} 000000000182FB40)
0124:fixme:oleacc:find_class_data unhandled window class: L"RichEdit20W"
0124:fixme:oleacc:find_class_data unhandled window class: L"Button"
0124:fixme:oleacc:find_class_data unhandled window class: L"Button"
0124:fixme:oleacc:find_class_data unhandled window class: L"Button"
0124:fixme:oleacc:find_class_data unhandled window class: L"RichEdit20W"
0124:fixme:oleacc:find_class_data unhandled window class: L"Button"
0124:fixme:uiautomation:msaa_provider_GetPatternProvider Unimplemented patternId 10002
0124:fixme:uiautomation:base_hwnd_provider_GetPatternProvider 000000000083B3A0, 10002, 000000000182F8A0: stub
0124:fixme:oleacc:find_class_data unhandled window class: L"#32769"
0124:fixme:uiautomation:msaa_provider_GetPatternProvider Unimplemented patternId 10002
0124:fixme:uiautomation:base_hwnd_provider_GetPatternProvider 0000000000833C10, 10002, 000000000182F8A0: stub
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.4, NixOS, 26.05 (Yarara), 26.05.20260108.3497aa5`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2+2`
 - nixpkgs: `/nix/store/aqhcr0kv7d91rfm0ca77rbakjk5gkbq6-source`

### Notify maintainers

@kira-bruneau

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
GitHub: https://github.com/NixOS/nixpkgs/issues/479497
