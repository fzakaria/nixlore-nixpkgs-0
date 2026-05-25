From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rapidhash: init at 3
Date: Mon, 25 May 2026 18:17:42 +0000
Message-ID: <524005.c4536292002@nixpkgs.nixlore.dev>
In-Reply-To: <524005@nixpkgs.nixlore.dev>
References: <524005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524005#issuecomment-4536292002
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> you'll need to add this, I'm sure CI will complain about this
> 
> ```
>   __structuredAttrs = true;
>   strictDeps = true;
> ```

does this even matter if we're not building?
