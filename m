From: "johnrichardrinehart" <johnrichardrinehart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audacity_4: init at 4.0.0
Date: Mon, 07 Sep 2026 12:28:45 +0000
Message-ID: <559623.c5570639743@nixpkgs.nixlore.dev>
In-Reply-To: <559623@nixpkgs.nixlore.dev>
References: <559623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559623#issuecomment-5570639743
X-GitHub-Login: johnrichardrinehart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Audacity 3 macOS deployment-target inconsistency seen in the review logs is addressed separately in #560876. That PR replaces the hard-coded minimums with `stdenv.hostPlatform.darwinMinVersion` and is kept separate because this is a fix to the upstream-maintained Audacity 3 package, not part of the Audacity 4 upgrade.

The deployment-target smoke checks pass; native Darwin build/runtime verification is still outstanding. This Audacity 4 PR is unchanged.
