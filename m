From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] avalonia: 11.3.9 -> 11.3.11
Date: Wed, 14 Jan 2026 14:07:40 +0000
Message-ID: <479907.c3749729420@nixpkgs.nixlore.dev>
In-Reply-To: <479907@nixpkgs.nixlore.dev>
References: <479907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479907#issuecomment-3749729420
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In addition to the update, I've also added a patch to remove windows-specific dependencies, which cause the build to fail on any SDK update.
