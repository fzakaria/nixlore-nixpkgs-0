From: "L-Colombo" <L-Colombo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: zotero
Date: Sun, 29 Nov 2026 16:32:05 +0000
Message-ID: <595059.c7258978793@nixpkgs.nixlore.dev>
In-Reply-To: <595059@nixpkgs.nixlore.dev>
References: <595059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/595059#issuecomment-7258978793
X-GitHub-Login: L-Colombo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's not a build issue per se, but rather that your system refuses to build the package due to the reasons described in the logs. This is, it depends on `firefox-esr-140-bin-unwrapped-140.17.0esr` which has reached EOL and marked as insecure, so you need to manually permit this package in your system configuration if you wish.

I understand that, but the problem remains that this package depends on a dependency that has reached EOL. Wouldn't it be better to update that dependency anyway?

In any case, I tried the solution of adding the package in the `permittedInsecurePackages` field (as suggested in the error message), but it still the build fails with the exact same error message.
