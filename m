From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fastly: Failure to build compute functions in Rust
Date: Mon, 24 Aug 2026 09:02:02 +0000
Message-ID: <555879.c5392971751@nixpkgs.nixlore.dev>
In-Reply-To: <555879@nixpkgs.nixlore.dev>
References: <555879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/555879#issuecomment-5392971751
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the detailed report @sofiaritz! As you discovered, the config.toml was out of date (it was an external configuration file not within the repo, until version 16.0.0). Starting with fastly version 16.0.0 releases contain this default TOML configuration what is much handier. I have opened https://github.com/NixOS/nixpkgs/pull/555989 and confirmed that I could build a function.
