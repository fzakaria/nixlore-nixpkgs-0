From: "christoph-heiss" <christoph-heiss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: floorp-bin (aarch64-linux)
Date: Wed, 17 Sep 2025 11:37:59 +0000
Message-ID: <443626.c3302586706@nixpkgs.nixlore.dev>
In-Reply-To: <443626@nixpkgs.nixlore.dev>
References: <443626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/443626#issuecomment-3302586706
X-GitHub-Login: christoph-heiss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at the date of the release artifacts of the tag at https://github.com/Floorp-Projects/Floorp/releases/tag/v12.1.4, they _indeed_ updated the builds. WTF?!

Upstream definitely does not care about reproducibility, as evidenced in https://github.com/Floorp-Projects/Floorp/discussions/1947, but this is just grossly negligent from them.

I'm going to open a upstream issue, but if this is intentional by them, then we unfortunately have to drop floorp-bin from nixpkgs - as this is not feasible, if they just randomly decide to re-release the same version tags. This actually has a security impact.
