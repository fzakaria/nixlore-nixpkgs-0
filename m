From: "zeekisthename" <zeekisthename@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixos 26.05 mate desktop fails to render .webp and .avif files in eye-of-mate
Date: Thu, 18 Jun 2026 22:14:55 +0000
Message-ID: <532493.c4746554816@nixpkgs.nixlore.dev>
In-Reply-To: <532493@nixpkgs.nixlore.dev>
References: <532493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/532493#issuecomment-4746554816
X-GitHub-Login: zeekisthename
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After numerous reinstalls and rebuilds .webp file format is being rendered in eye-of-mate file viewer.

However .avif  file format does not render all .avif files.

Note that gthumb does open the .avif that eye-of-mate does not, so it appears that there is a bug that prevents some .avif from being rendered. 

Here is an excerpted portion of an .avif file that renders in eye-of-mate in another distro, but not Nixos:

  Metadata:
    major_brand     : avif
    minor_version   : 0
    compatible_brands: avifmif1
  Duration: N/A, start: 0.000000, bitrate: N/A
  Stream #0:0[0x1]: Video: av1 (libdav1d) (Main) (av01 / 0x31307661), yuv420p(pc, smpte170m/unknown/unknown), 634x386 [SAR 1:1 DAR 317:193], 1 fps, 1 tbr, 1 tbn (default)

Eye-of-mate in Nixos indicates: BMFF parsing failed, however in several other distros this does not occur and the file renders.
