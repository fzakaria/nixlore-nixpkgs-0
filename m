From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vivaldi: 26.05 8.1.4087.48 undefined symbol: av_dynamic_hdr_smpte2094_app5_to_t35
Date: Fri, 31 Jul 2026 02:23:41 +0000
Message-ID: <542284.c5138535370@nixpkgs.nixlore.dev>
In-Reply-To: <542284@nixpkgs.nixlore.dev>
References: <542284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/542284#issuecomment-5138535370
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In my case, I've solved it by pinning `vivaldi-ffmpeg-codecs` to the version in #540805:

https://github.com/GGG-KILLER/nixos-configs/blob/c0fad13e104f37c311e22b93e72ac2816d40a4b7/packages/vivaldi-wayland.nix#L19-L39
