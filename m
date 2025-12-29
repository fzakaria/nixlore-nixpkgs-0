From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bob: drop
Date: Mon, 29 Dec 2025 15:12:28 +0000
Message-ID: <474983.r3616106583@nixpkgs.nixlore.dev>
In-Reply-To: <474983@nixpkgs.nixlore.dev>
References: <474983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474983#pullrequestreview-3616106583
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The latest release was on April 20, 2023.

While I noticed that previous vulnerabilities were patched and backported, I agree with dropping this package. Upstream has not issued a new release containing these security fixes for over a year, and now additional vulnerabilities require patching. At this point, the maintenance burden and security risk outweigh the benefit of keeping it in Nixpkgs.

Reviewed-by: iedame <iedame@users.noreply.github.com>
