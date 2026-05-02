From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] polymc: init at 8.2-unstable-2026-10-29
Date: Sat, 02 May 2026 17:07:17 +0000
Message-ID: <461881.c4364313931@nixpkgs.nixlore.dev>
In-Reply-To: <461881@nixpkgs.nixlore.dev>
References: <461881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461881#issuecomment-4364313931
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Please fix the remaining checks failures.
> 
> Roger. Keep in mind that the package `polymc` will not be usable till #510526 is merged onto master.
> 
> `polymc-unwrapped` should still work, however.

@MattSturgeon said this can be merged without `__structuredAttrs=true` in this case https://github.com/NixOS/nixpkgs/pull/510425#discussion_r3176070870
