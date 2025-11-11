From: "Samasaur1" <Samasaur1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] swiftPackages.swift: fix unguarded-availability issues
Date: Tue, 11 Nov 2025 05:36:26 +0000
Message-ID: <459987.c3515073948@nixpkgs.nixlore.dev>
In-Reply-To: <459987@nixpkgs.nixlore.dev>
References: <459987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459987#issuecomment-3515073948
X-GitHub-Login: Samasaur1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do see the that Linux build fails, but that seems to be an entirely different issue (that already exists on staging-next, so not caused by this PR). Since this does fix the Darwin-specific issue, could this PR be merged as is even though the Linux issue is not yet resolved?
