From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] gomuks-web: 26.05 -> 26.06
Date: Fri, 03 Jul 2026 10:16:20 +0000
Message-ID: <532342.r4625012585@nixpkgs.nixlore.dev>
In-Reply-To: <532342@nixpkgs.nixlore.dev>
References: <532342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532342#pullrequestreview-4625012585
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Neither the current version or this update actually build

```

../go/pkg/mod/github.com/strukturag/libheif@v1.21.2/go/heif/heif.go:516:63: cannot use uint32(compression) (value of type uint32) as _Ctype_heif_compression_format value in variable declaration
../go/pkg/mod/github.com/strukturag/libheif@v1.21.2/go/heif/heif.go:717:58: cannot use uint32(colorspace) (value of type uint32) as _Ctype_heif_colorspace value in variable declaration
../go/pkg/mod/github.com/strukturag/libheif@v1.21.2/go/heif/heif.go:717:78: cannot use uint32(chroma) (value of type uint32) as _Ctype_heif_chroma value in variable declaration
../go/pkg/mod/github.com/strukturag/libheif@v1.21.2/go/heif/heif.go:738:53: cannot use uint32(colorspace) (value of type uint32) as _Ctype_heif_colorspace value in variable declaration
../go/pkg/mod/github.com/strukturag/libheif@v1.21.2/go/heif/heif.go:738:73: cannot use uint32(chroma) (value of type uint32) as _Ctype_heif_chroma value in variable declaration
../go/pkg/mod/github.com/strukturag/libheif@v1.21.2/go/heif/heif.go:761:45: cannot use uint32(channel) (value of type uint32) as _Ctype_heif_channel value in variable declaration
../go/pkg/mod/github.com/strukturag/libheif@v1.21.2/go/heif/heif.go:767:46: cannot use uint32(channel) (value of type uint32) as _Ctype_heif_channel value in variable declaration
../go/pkg/mod/github.com/strukturag/libheif@v1.21.2/go/heif/heif.go:773:54: cannot use uint32(channel) (value of type uint32) as _Ctype_heif_channel value in variable declaration
../go/pkg/mod/github.com/strukturag/libheif@v1.21.2/go/heif/heif.go:779:60: cannot use uint32(channel) (value of type uint32) as _Ctype_heif_channel value in variable declaration
../go/pkg/mod/github.com/strukturag/libheif@v1.21.2/go/heif/heif.go:1167:47: cannot use uint32(channel) (value of type uint32) as _Ctype_heif_channel value in variable declaration
../go/pkg/mod/github.com/strukturag/libheif@v1.21.2/go/heif/heif.go:1167:47: too many errors
```
