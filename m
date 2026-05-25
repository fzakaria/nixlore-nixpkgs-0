From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deadbeefPlugins.*: move env variables into env
Date: Mon, 25 May 2026 12:11:44 +0000
Message-ID: <523981.c4534151951@nixpkgs.nixlore.dev>
In-Reply-To: <523981@nixpkgs.nixlore.dev>
References: <523981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523981#issuecomment-4534151951
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
pkgs/os-specific/bsd/openbsd/pkgs/rtld/package.nix:  NIX_CFLAGS_COMPILE = "-Wno-error";
pkgs/os-specific/bsd/netbsd/pkgs/libpthread/package.nix:  NIX_CFLAGS_COMPILE_BEFORE = "-isystem ${stdenvLibcMinimal.cc.libc.dev}/include";
pkgs/os-specific/bsd/netbsd/pkgs/i18n_module.nix:  NIX_CFLAGS_COMPILE_BEFORE = "-isystem ${stdenvLibcMinimal.cc.libc.dev}/include";
pkgs/os-specific/bsd/netbsd/pkgs/libutil.nix:  NIX_CFLAGS_COMPILE_BEFORE = "-isystem ${stdenvLibcMinimal.cc.libc.dev}/include";
pkgs/os-specific/bsd/freebsd/pkgs/fsck_msdosfs.nix:  NIX_CFLAGS_COMPILE = [
pkgs/os-specific/bsd/freebsd/pkgs/sys/package.nix:  NIX_CFLAGS_COMPILE = [
pkgs/os-specific/bsd/freebsd/pkgs/drm-kmod-firmware.nix:  NIX_CFLAGS_COMPILE = "-fno-stack-protector";
pkgs/os-specific/bsd/freebsd/pkgs/vtfontcvt.nix:  NIX_CFLAGS_COMPILE = [
pkgs/os-specific/bsd/freebsd/pkgs/bin.nix:  NIX_CFLAGS_COMPILE = [
pkgs/os-specific/bsd/freebsd/pkgs/devd.nix:  NIX_CFLAGS_COMPILE = [
pkgs/os-specific/bsd/freebsd/pkgs/libsysdecode.nix:  NIX_CFLAGS_COMPILE = [
pkgs/os-specific/bsd/freebsd/pkgs/drm-kmod/package.nix:  NIX_CFLAGS_COMPILE = [
pkgs/development/libraries/gstreamer/icamerasrc/default.nix:  NIX_CFLAGS_COMPILE = [
pkgs/development/compilers/dotnet/source/vmr.nix:  NIX_CFLAGS_COMPILE = "-Wno-unused-command-line-argument";
pkgs/development/compilers/flutter/engine/package.nix:  NIX_CFLAGS_COMPILE = [
pkgs/games/dwarf-fortress/dfhack/default.nix:  NIX_CFLAGS_COMPILE = [
pkgs/by-name/al/albyhub/ldk-node/default.nix:  NIX_CFLAGS_COMPILE = "-Wno-error=stringop-overflow";
pkgs/by-name/so/sourceHighlight/package.nix:  NIX_CFLAGS_COMPILE = "-lgcc";
pkgs/by-name/vg/vg/package.nix:  NIX_CFLAGS_COMPILE = toString [
pkgs/applications/audio/deadbeef/plugins/lyricbar.nix:  NIX_CFLAGS_COMPILE = "-Wno-incompatible-pointer-types";
pkgs/applications/audio/deadbeef/plugins/musical-spectrum.nix:  NIX_CFLAGS_COMPILE = "-Wno-incompatible-pointer-types";
pkgs/applications/video/obs-studio/plugins/obs-source-record.nix:  NIX_CFLAGS_COMPILE = [ "-Wno-error=deprecated-declarations" ];
pkgs/applications/video/obs-studio/plugins/obs-hyperion/default.nix:  NIX_CFLAGS_COMPILE = [ "-Wno-error" ];
```

@SFrijters a quick `grep` reveals a few ther candidates
