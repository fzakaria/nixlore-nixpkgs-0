From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pgadmin4: 9.14 -> 9.18
Date: Fri, 02 Oct 2026 15:52:39 +0000
Message-ID: <569309.c5956085349@nixpkgs.nixlore.dev>
In-Reply-To: <569309@nixpkgs.nixlore.dev>
References: <569309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569309#issuecomment-5956085349
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This very well could be me, but when trying to access `pgadmin4-desktopmode` via the browser, it always errors with
> 
> ```
> Content-Security-Policy: The page’s settings blocked a JavaScript eval (script-src) from being executed because it violates the following directive: “script-src 'self' 'nonce-AL_Gq2IDJ3HOaFLVjN6hSw'” (Missing 'unsafe-eval')
> ```
> 
> seems to be related to [pgadmin-org/pgadmin4#10308](https://github.com/pgadmin-org/pgadmin4/pull/10308)
> 
> edit: Based on what I can tell, this is caused by webpack not being built in production mode
> 
> using `NODE_ENV=production yarn webpacker` seems to fix the problem

Thanks. Please give it a try.
