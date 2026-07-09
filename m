From: "aduh95" <aduh95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nodejs_24: fd tracking warnings ("opened in unmanaged mode twice") on aarch64-darwin due to libcxx 21 change
Date: Thu, 09 Jul 2026 19:23:29 +0000
Message-ID: <536039.c4928746415@nixpkgs.nixlore.dev>
In-Reply-To: <536039@nixpkgs.nixlore.dev>
References: <536039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/536039#issuecomment-4928746415
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do we need a patch for nodejs_26?

No, nodejs_26 is not affected, see the explainer in the OP for more details. If you're seeing issues, you're either unknowingly using `nodejs_24`, or seeing another (likely unrelated) error.

> By the way the fix for nodejs_24 is still in the staging channel

FYI there's no such thing as a staging channel, at least not in the [official channels](https://status.nixos.org/).
Unfortunately it will take a while for the fix to make its way to unstable (ironically it should be available on stable before unstable), there's nothing to do but wait (I mean, you can always use an overlay, depending on your use case, that may or may not be worth it).
