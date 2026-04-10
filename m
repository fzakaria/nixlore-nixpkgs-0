From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] podman-desktop: pin nodejs version for fetchPnpmDeps; extract nodejs version from package.json
Date: Fri, 10 Apr 2026 23:24:07 +0000
Message-ID: <508777.c4227305447@nixpkgs.nixlore.dev>
In-Reply-To: <508777@nixpkgs.nixlore.dev>
References: <508777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508777#issuecomment-4227305447
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We'll need the first patch in the series to enable [backport of 1.26.2 bump](https://github.com/NixOS/nixpkgs/pull/508520) on `release-25.11` branch. The bump delivers a CVE fix. Hence adding `security` label.
