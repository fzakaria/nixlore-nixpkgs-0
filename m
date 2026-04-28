From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] caffeine: Build from source
Date: Tue, 28 Apr 2026 22:04:51 +0000
Message-ID: <470804.c4339421969@nixpkgs.nixlore.dev>
In-Reply-To: <470804@nixpkgs.nixlore.dev>
References: <470804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470804#issuecomment-4339421969
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


I'm not sure if this is a codesigning issue or what, but FYI this broke the functionality of the package entirely: #514418

Unless we can get codesigning working correctly, this probably needs to be reverted.
