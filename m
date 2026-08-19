From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-26.05] nixos/gnome: add glycin-thumbnailer and gst-thumbnailers
Date: Wed, 19 Aug 2026 18:56:15 +0000
Message-ID: <554380.r4975722445@nixpkgs.nixlore.dev>
In-Reply-To: <554380@nixpkgs.nixlore.dev>
References: <554380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554380#pullrequestreview-4975722445
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- Change should be acceptable for the release
- Verified that all of `glycin-thumbnailer{,.passthru.tests}` and `nixosTests.gnome` build on `x86_64-linux`
- Verified basic functionality of the `glycin-thumbnailer` binary on `x86_64-linux`
- Tested thumbnailing in Nautilus in an `x86_64-linux` GNOME VM for both an HEIF image and an MP4 video. (Both formats are unsupported by the thumbnailers shipped with the default GNOME config before the changes in this PR.)

Reviewed-by: thunze <thunze@users.noreply.github.com>
