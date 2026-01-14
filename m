From: "tbertels" <tbertels@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] streamcontroller: Add updateScript
Date: Wed, 14 Jan 2026 19:52:38 +0000
Message-ID: <479718.c3751382455@nixpkgs.nixlore.dev>
In-Reply-To: <479718@nixpkgs.nixlore.dev>
References: <479718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479718#issuecomment-3751382455
X-GitHub-Login: tbertels
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By the way, I wonder if 
`  passthru.updateScript = gitUpdater { };`
is actually needed for the auto update since no parameter is given.
