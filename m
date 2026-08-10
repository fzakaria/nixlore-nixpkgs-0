From: "kaynetik" <kaynetik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hunk: 0.17.7 -> 0.18.0
Date: Mon, 10 Aug 2026 06:32:09 +0000
Message-ID: <550760.c5236699024@nixpkgs.nixlore.dev>
In-Reply-To: <550760@nixpkgs.nixlore.dev>
References: <550760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550760#issuecomment-5236699024
X-GitHub-Login: kaynetik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI This isn't directly related to `hunk`, from what I see. 

It fails on the recursion in the `testStandaloneConfigFunctionPkgs` on `allowUnfree`. 
Will check later if this is a known issue.
