From: "DataHearth" <DataHearth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hoppscotch: EGL display error
Date: Thu, 26 Feb 2026 13:12:16 +0000
Message-ID: <442373.c3966544755@nixpkgs.nixlore.dev>
In-Reply-To: <442373@nixpkgs.nixlore.dev>
References: <442373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/442373#issuecomment-3966544755
X-GitHub-Login: DataHearth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @LamprosPitsillos , I've check on hyprland and nixos, no issue.

Hyprland infos:
```
Hyprland 0.53.3 built from branch v0.53.3-b at commit dd220efe7b1e292415bd0ea7161f63df9c95bfd3 clean (version: bump to 0.53.3).
Date: 2026-01-24
Tag: v0.53.3, commits: -1

Libraries:
Hyprgraphics: built against 0.5.0, system has unknown
Hyprutils: built against 0.11.0, system has unknown
Hyprcursor: built against 0.1.13, system has unknown
Hyprlang: built against 0.6.8, system has unknown
Aquamarine: built against 0.10.0, system has unknown

Version ABI string: dd220efe7b1e292415bd0ea7161f63df9c95bfd3_aq_0.10_hu_0.11_hg_0.5_hc_0.1_hlg_0.6
flags set:
nix
```
NixOS infos:
```
26.05.20260217.0182a36 (Yarara)
```
Do you have xwayland enabled? I know some electron app have issues with Hyprland + NixOS if they're built against an old version of electron.

https://github.com/user-attachments/assets/b047bcf8-6417-4114-8def-15b1aa60045d
