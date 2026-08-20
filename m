From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ci: Flag mass rebuilds on staging-nixos
Date: Thu, 20 Aug 2026 21:53:48 +0000
Message-ID: <553786.c5362343177@nixpkgs.nixlore.dev>
In-Reply-To: <553786@nixpkgs.nixlore.dev>
References: <553786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553786#issuecomment-5362343177
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverted the `staging-nixos` type introduction and fell back to prefix check instead. Addressed the scripts invocation comment. Left the actual fix in the branch for now unless you have strong preference for split.
