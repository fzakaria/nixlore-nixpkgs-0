From: "melvyn2" <melvyn2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Plasma 6.6's Spectacle OCR not working despite tesseract being installed.
Date: Fri, 30 Oct 2026 14:15:55 +0000
Message-ID: <491913.c6524964044@nixpkgs.nixlore.dev>
In-Reply-To: <491913@nixpkgs.nixlore.dev>
References: <491913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/491913#issuecomment-6524964044
X-GitHub-Login: melvyn2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Having to use an overlay which can't fetch spectacle from the cache feels very clunky for a feature built-in to the program. Maybe a `spectacleFull` package is needed, but I'm not sure how costly that would be for storage and build time.
