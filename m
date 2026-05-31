From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.onepassword-sdk: add py.typed for PEP 561 compliance
Date: Sun, 31 May 2026 13:06:43 +0000
Message-ID: <526222.c4586773096@nixpkgs.nixlore.dev>
In-Reply-To: <526222@nixpkgs.nixlore.dev>
References: <526222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526222#issuecomment-4586773096
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that could be acceptable, but it would be better to submit a PR upstream adding the file, and then applying the commit using `postPatch`.
