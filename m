From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] d2: add `withImageSupport` guard to allow closure size reduction
Date: Sun, 05 Jul 2026 23:34:56 +0000
Message-ID: <538666.r4632182379@nixpkgs.nixlore.dev>
In-Reply-To: <538666@nixpkgs.nixlore.dev>
References: <538666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538666#pullrequestreview-4632182379
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe add a `d2Minimal` package alias? Or anything else to make this version available on cache.nixos.org?

I personally think it would be even nicer to have the slim version by default and the one supporting non-svg images as `d2Full`, but that's just my personal preference.
