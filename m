From: "kashw2" <kashw2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: git: NLS translations missing on Darwin after enabling strictDeps
Date: Sun, 06 Sep 2026 10:46:31 +0000
Message-ID: <560314.c5558706226@nixpkgs.nixlore.dev>
In-Reply-To: <560314@nixpkgs.nixlore.dev>
References: <560314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/560314#issuecomment-5558706226
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks a bunch for the detail in this. I'll take a look at this on one of my `aarch64-darwin` machines. I also share the same suspicions that this is some propagated issue and this may be as simple to resolve as including `libintl` guarded on both `nlsSupport` and appropriate systems
