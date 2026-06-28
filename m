From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wox: 2.0.2 -> 2.2.0; refactor derivation & adopt
Date: Sun, 28 Jun 2026 14:48:00 +0000
Message-ID: <533204.c4826447746@nixpkgs.nixlore.dev>
In-Reply-To: <533204@nixpkgs.nixlore.dev>
References: <533204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533204#issuecomment-4826447746
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @gepbird should we backport this? I can't really tell for sure since I haven't used this program before, but there may be breaking changes.

I added the backport label, because `pnpm_9` is EOL and will be marked as insecure on stable soon (https://github.com/NixOS/nixpkgs/pull/536106).

I'll leave it to the maintainers to accept or decline the backport, if it contains breaking changes that users would affect users, feel free to close it. I'm always assuming upstream follows semver and minor/patch backports are fine.

If it shouldn't be backported, you can remove `meta.knownVulnerabilities` from `pnpm_9` inside the wox derivation to fix the insecure warning.
