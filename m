From: "CyberShadow" <CyberShadow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] D 2.112.1
Date: Thu, 28 May 2026 20:27:12 +0000
Message-ID: <479273.c4567924872@nixpkgs.nixlore.dev>
In-Reply-To: <479273@nixpkgs.nixlore.dev>
References: <479273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479273#issuecomment-4567924872
X-GitHub-Login: CyberShadow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the hesitance to merge this may be due to the `aarch64-darwin` build failures. I don't have such systems so I can't help much here, but the `Failed to execute '/private/tmp/ldmd2' (Permission denied)` error makes me wonder if it's something like a non-executable `/private/tmp` or other similar permissions / security issue.
