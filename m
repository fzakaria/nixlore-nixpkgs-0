From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] onnx: 1.20.1 -> 1.21.0
Date: Tue, 14 Apr 2026 07:12:19 +0000
Message-ID: <504718.c4241932315@nixpkgs.nixlore.dev>
In-Reply-To: <504718@nixpkgs.nixlore.dev>
References: <504718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504718#issuecomment-4241932315
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does this make sense to backport because of #508657? ~I can make the cherry-pick commit but wanted to check in case folks are about the number of rebuilds.~
> 
> Edit: I see that this is a new package setup so this can't be easily cherry picked. There have been a good amount of changes since 1.19.0 that will need to get ported. Happy to do that if that seems like the move, but will defer on if that makes sense or not.

You can try if you want, but I'd rather not backport it.
The ML/scientific stack is very complex and has to be maintained "altogether" to prevent version drift. If you start to backport tiny bits here and there, it might become really hard to handle.
Furthermore, `onnx` has a fairly huge blast radius, so I'd be very cautious with changing it.
