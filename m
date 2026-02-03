From: "kuflierl" <kuflierl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-25.11] quickjs{,-ng}: react to CVE-2026-1144 and CVE-2026-1145
Date: Tue, 03 Feb 2026 08:20:32 +0000
Message-ID: <486490.r3743756253@nixpkgs.nixlore.dev>
In-Reply-To: <486490@nixpkgs.nixlore.dev>
References: <486490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486490#pullrequestreview-3743756253
X-GitHub-Login: kuflierl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Hold on, why did you add the known vulnerabilities meta flag for vulnerabilities that you just patched. The package is now marked vulnerable even though it isn't.
