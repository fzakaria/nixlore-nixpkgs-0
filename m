From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] just: install the provided agent skill
Date: Fri, 23 Oct 2026 06:00:12 +0000
Message-ID: <575896.c6358533264@nixpkgs.nixlore.dev>
In-Reply-To: <575896@nixpkgs.nixlore.dev>
References: <575896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575896#issuecomment-6358533264
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think this error is related to this change. I can reproduce the error on `aarch64-darwin` by just compiling the package before this change. 
Edit: The error is also present on the current master. @doronbehar Are you aware of this failing test?
