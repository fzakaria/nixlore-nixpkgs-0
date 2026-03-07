From: "davidkern" <davidkern@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tracy: 0.11.1 -> {0.11.1, 0.12.2, 0.13.1}
Date: Sat, 07 Mar 2026 19:12:05 +0000
Message-ID: <476455.c4017146034@nixpkgs.nixlore.dev>
In-Reply-To: <476455@nixpkgs.nixlore.dev>
References: <476455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476455#issuecomment-4017146034
X-GitHub-Login: davidkern
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @davidkern, FWIW, I am following this PR so as soon as you say it's ready it can be merged.
> 
> AFAICT, the version retention policy update to the README is the only thing still pending? Since the xorg issue seems to apply to 25.11, not unstable?

Thanks @toonn, this is ready to merge.

Documented retention guidelines are:
- Packages in nixpkgs track latest `tracy`
- We keep around three versions unless release cadence changes
- If an older release is problematic for a nixpkgs upgrade, we drop it

Re: xorg, not carrying it forward for unstable since it is deprecated. These derivations wouldn't be expected to be compatible with 25.11.
