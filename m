From: "ljxfstorm" <ljxfstorm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gemini-cli-bin: init at 0.3.4
Date: Sat, 06 Sep 2025 01:09:59 +0000
Message-ID: <432759.c3260159499@nixpkgs.nixlore.dev>
In-Reply-To: <432759@nixpkgs.nixlore.dev>
References: <432759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432759#issuecomment-3260159499
X-GitHub-Login: ljxfstorm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would be cool to get this merged, probably the easiest way to get regular updates on such a fast moving target. I tried to update the regular gemini derivation to 0.3.2 and there's a dependency now trying to download ripgrep as part of the build (couldn't find an easy way to disable that).

That's bad news for this package too, as we can't easily identify new runtime dependencies.
