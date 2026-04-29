From: "lbarraga" <lbarraga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: orca-slicer: Crashes and No preview
Date: Wed, 29 Apr 2026 19:10:36 +0000
Message-ID: <513195.c4346766114@nixpkgs.nixlore.dev>
In-Reply-To: <513195@nixpkgs.nixlore.dev>
References: <513195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/513195#issuecomment-4346766114
X-GitHub-Login: lbarraga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I too have this issue. Here is the relevant system info:
```bash
$ nix-shell -p nix-info --run "nix-info -m" 
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.80, NixOS, 25.11 (Xantusia), 25.11.20260407.4e92bbc`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.4`
 - nixpkgs: `/nix/store/85f9midijl8vwcf3qs9pmf3s5n13s5nc-source`


$ echo $XDG_SESSION_TYPE  
wayland

$ nvidia-smi | grep "Driver Version" 
| NVIDIA-SMI 580.142                Driver Version: 580.142        CUDA Version: 13.0     |
```
When i run `orca-slicer` i get no debug output though. However, i do see this:

https://github.com/user-attachments/assets/5148e1ab-24c0-412a-89bb-c5496a3a70ea

The tabs are clickable but don't seem to be switching to anything
