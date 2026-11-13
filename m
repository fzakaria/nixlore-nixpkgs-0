From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stdenvAdapters.withCFlags: Passes unsupported arguments to bootstrapped gcc
Date: Fri, 13 Nov 2026 16:19:37 +0000
Message-ID: <587730.c6858596485@nixpkgs.nixlore.dev>
In-Reply-To: <587730@nixpkgs.nixlore.dev>
References: <587730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/587730#issuecomment-6858596485
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The closest you can get is ny impurely using NIX_CFLAGS, or `config.replaceStdenv`. But again, neither are really supported and it's up to you to make it work.
