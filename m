From: "c4patino" <c4patino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tor-browser: remove deprecated useHardenedMalloc
Date: Thu, 30 Oct 2025 14:33:25 +0000
Message-ID: <453988.c3468334313@nixpkgs.nixlore.dev>
In-Reply-To: <453988@nixpkgs.nixlore.dev>
References: <453988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453988#issuecomment-3468334313
X-GitHub-Login: c4patino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@felschr I think this needs to be backported before we can backport #456901. Because of the formatting changes the diff is too large. I don't think the hardened malloc counts as a breaking change so we should be able to backport fine.
