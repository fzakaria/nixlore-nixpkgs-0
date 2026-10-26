From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] python3Packages.pillow-heif: 1.4.0 -> 1.8.0
Date: Mon, 26 Oct 2026 23:26:06 +0000
Message-ID: <572479.r5660434101@nixpkgs.nixlore.dev>
In-Reply-To: <572479@nixpkgs.nixlore.dev>
References: <572479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572479#pullrequestreview-5660434101
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This unbreaks pillow-heif on `staging-next-26.05` ([Hydra](https://hydra.nixos.org/build/350605038/step/2/log)).

- Change should be acceptable for the release
  - We're not affected by the removal of pi-heif because that's a separate package we don't package
- Verified that `python3{13,14}Packages.pillow-heif` build on all 3 major platforms

Reviewed-by: thunze <thunze@users.noreply.github.com>
