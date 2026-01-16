From: "byteforge38" <byteforge38@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] config: add replaceStdenv, cudaCapabilities, cudaForwardCompat options
Date: Fri, 16 Jan 2026 03:08:12 +0000
Message-ID: <479234.c3757901273@nixpkgs.nixlore.dev>
In-Reply-To: <479234@nixpkgs.nixlore.dev>
References: <479234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479234#issuecomment-3757901273
X-GitHub-Login: byteforge38
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmmm... turns out it's not dead code - CI failed cuz some contexts like tarball builds don't go through the module system, so the attribute doesn't exist there. Let me revert it
