From: "Lillecarl" <Lillecarl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Partially revert "nixos/kernel: Allow controlling modules with attrsets"
Date: Sun, 10 Aug 2025 18:51:33 +0000
Message-ID: <430429.c3172826410@nixpkgs.nixlore.dev>
In-Reply-To: <430429@nixpkgs.nixlore.dev>
References: <430429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430429#issuecomment-3172826410
X-GitHub-Login: Lillecarl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Do you think it makes sense to support attrset config for blacklistedKernelModules like this PR does? I'm really struggling to see the benefits of an attrset in this case.
> 
> There's no reason _not_ to have it. The point is that one module can disagree with what another module has set and `mkForce` it to be different. Tbh I'm not even sure this PR should be merged because the problem the original change created can be solved with a much better workaround; the only reason this revert is a good idea is because of the break in compatibility the change caused. So I'm gonna let others decide if the merge button should be pressed on this, because I'm unsure.

Are we really at the point where we break people's system for a usecase nobody has because it could be better for a potential usecase and then don't revert it or implement a good solution? 

Hilarious
