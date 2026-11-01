From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: immich: security issues < 3.3.0
Date: Sun, 01 Nov 2026 16:44:22 +0000
Message-ID: <581351.c6560858999@nixpkgs.nixlore.dev>
In-Reply-To: <581351@nixpkgs.nixlore.dev>
References: <581351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/581351#issuecomment-6560858999
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Titaniumtown We decided to not backport to the existing `immich` package: https://github.com/NixOS/nixpkgs/pull/539560#pullrequestreview-5430840465
I still have my [PR for `immich_3`](https://github.com/NixOS/nixpkgs/pull/566831) open, but I don't think anyone wants that either, so I'm guessing we just won't backport at all.

As for this issue, I'll just open a PR to add these CVEs to the known vulnerabilities. Don't think there's anything else we can do. 26.11 is just around the corner too.
