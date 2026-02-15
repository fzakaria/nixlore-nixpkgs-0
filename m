From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] navidrome: 0.60.0 -> 0.60.3
Date: Sun, 15 Feb 2026 15:50:56 +0000
Message-ID: <488091.c3904719849@nixpkgs.nixlore.dev>
In-Reply-To: <488091@nixpkgs.nixlore.dev>
References: <488091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488091#issuecomment-3904719849
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cimm isn't the default version of golang in 25.11 different from the default in unstable? If so the fact that this uses `buildGoModule` which uses the default version of golang is your problem, as part of your overlay you'll also have to override the version of golang.
