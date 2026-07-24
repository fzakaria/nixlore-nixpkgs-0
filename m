From: "yvnth" <yvnth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wezterm: may not send notifications on macos due to being unsigned
Date: Fri, 24 Jul 2026 17:46:23 +0000
Message-ID: <545211.c5072804361@nixpkgs.nixlore.dev>
In-Reply-To: <545211@nixpkgs.nixlore.dev>
References: <545211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/545211#issuecomment-5072804361
X-GitHub-Login: yvnth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

turns out nixpkgs CI treats any eval-time warning as a hard failure, so that approach breaks the build. still no clean fix on the nixpkgs side beyond documenting it, since the root cause is Apple's signing requirement
