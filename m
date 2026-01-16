From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] config: add replaceStdenv, cudaCapabilities, cudaForwardCompat options
Date: Fri, 16 Jan 2026 18:13:19 +0000
Message-ID: <479234.c3761233885@nixpkgs.nixlore.dev>
In-Reply-To: <479234@nixpkgs.nixlore.dev>
References: <479234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479234#issuecomment-3761233885
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In principle I'm okay with this; I do want to warn you that adding types for some options can have unintended consequences via strictness induced by module system checking the types. I ran into some infinite recursion errors when I had tried adding options for `allowlistedLicenses` and `blocklistedLicenses` previously.
