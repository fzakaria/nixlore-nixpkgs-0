From: "lisanna-dettwyler" <lisanna-dettwyler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] devShell interface
Date: Mon, 27 Apr 2026 06:33:05 +0000
Message-ID: <509697.c4324693288@nixpkgs.nixlore.dev>
In-Reply-To: <509697@nixpkgs.nixlore.dev>
References: <509697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509697#issuecomment-4324693288
X-GitHub-Login: lisanna-dettwyler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@roberth afaik this is in a fully functional state now on both ends, and I also went ahead and did the work needed for the bootstrap derivations to have devshells, I'd appreciate you taking a peek ^-^ keeping it as a draft for now because I may want to add more tests and definitely documentation for the new `removeAttrs` and `removeDerivationAttrs` helpers, assuming we keep them (I at least think they're useful)
