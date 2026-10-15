From: "nekowinston" <nekowinston@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] samurai: fix darwin build by clearing LDLIBS
Date: Thu, 15 Oct 2026 20:05:53 +0000
Message-ID: <573015.c6201206849@nixpkgs.nixlore.dev>
In-Reply-To: <573015@nixpkgs.nixlore.dev>
References: <573015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573015#issuecomment-6201206849
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream does this on CI https://github.com/michaelforney/samurai/blob/b37524dbb762adfd140e5c306fc4b1aa258971bf/.github/workflows/build.yml#L12 and recommends it in their README https://github.com/michaelforney/samurai/blob/b37524dbb762adfd140e5c306fc4b1aa258971bf/README.md?plain=1#L31-L36

Homebrew also does this: https://github.com/Homebrew/homebrew-core/blob/3f7f061f0dda00a029b40738d49fb7668d368ed8/Formula/s/samurai.rb#L21
