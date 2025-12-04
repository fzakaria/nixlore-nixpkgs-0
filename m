From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tiktoken: fix cross build
Date: Thu, 04 Dec 2025 12:40:11 +0000
Message-ID: <467796.c3612063634@nixpkgs.nixlore.dev>
In-Reply-To: <467796@nixpkgs.nixlore.dev>
References: <467796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467796#issuecomment-3612063634
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not needed anymore if we merge this instead which fixes all setuptools-rust based packages: https://github.com/NixOS/nixpkgs/pull/467817
This deprecates the hook entirely and instead makes `setuptools-rust` just do the right setup by default.
