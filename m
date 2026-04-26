From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/44] darwin.sourceRelease: 14.4/15.4/15.6 -> 26.3
Date: Sun, 26 Apr 2026 01:01:44 +0000
Message-ID: <511211.rc3142805834@nixpkgs.nixlore.dev>
In-Reply-To: <511211.patch.c9d502a8cb46@nixpkgs.nixlore.dev>
References: <511211@nixpkgs.nixlore.dev> <511211.patch.c9d502a8cb46@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511211#discussion_r3142805834
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/by-name/fi/file_cmds/meson.build.in b/pkgs/os-specific/darwin/by-name/fi/file_cmds/meson.build.in
> @@ -219,9 +220,10 @@ executable(
>      'ls',
>      c_args : [
>          # https://github.com/apple-oss-distributions/xnu/blob/94d3b452840153a99b38a3a9659680b2a006908e/bsd/sys/stat.h#L520
> +        '-DCOLORLS',
>          '-DSF_DATALESS=0x40000000',

Comment is now attached to the wrong line?
