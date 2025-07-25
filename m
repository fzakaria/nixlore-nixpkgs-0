From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-spice: format
Date: Fri, 25 Jul 2025 18:37:39 +0000
Message-ID: <428350.c3119940791@nixpkgs.nixlore.dev>
In-Reply-To: <428350@nixpkgs.nixlore.dev>
References: <428350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428350#issuecomment-3119940791
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The difference is that a merge queue will only reject PRs that are actually problematic; changing the required checks will reject everything. (Which also means that breaking the branch is more likely, because people will feel compelled to override it more.)
