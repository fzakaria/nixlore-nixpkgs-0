From: "terlar" <terlar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] d2Minimal: init
Date: Wed, 16 Sep 2026 08:08:51 +0000
Message-ID: <558066.c5694203512@nixpkgs.nixlore.dev>
In-Reply-To: <558066@nixpkgs.nixlore.dev>
References: <558066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558066#issuecomment-5694203512
X-GitHub-Login: terlar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This won't be needed anymore in the latest version:

https://github.com/d2lang/d2/issues/2865#issuecomment-5528038462:
> Closing as resolved by https://github.com/d2lang/d2/pull/2868: D2 no longer uses Playwright or Chromium for PNG, GIF, PDF, or PPTX rendering.

So we should focus on removing this as part of https://github.com/NixOS/nixpkgs/pull/563115.
