From: "Peter Kaukov" <peter@kaukov.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.paramiko: enable versioning support
Date: Mon, 28 Sep 2026 18:45:18 +0000
Message-ID: <567978.patch.2843bdf3b86f@nixpkgs.nixlore.dev>
In-Reply-To: <567978@nixpkgs.nixlore.dev>
References: <567978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567978/commits/2843bdf3b86f3a93d46933f001464dcbe4a67a83
X-GitHub-Login: Kaukov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This will allow packages such as sqlit-tui to use the version 3 of the
package which has working SSH tunneling support while allowing all the
other packages the build against the latest available/supported version.
---
[nixlore: this commit changes 54730 files, too many to show as a patch.]

The whole patch: https://github.com/NixOS/nixpkgs/commit/2843bdf3b86f3a93d46933f001464dcbe4a67a83.patch
