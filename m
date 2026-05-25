From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rapidhash: init at 3
Date: Mon, 25 May 2026 13:13:41 +0000
Message-ID: <524005.r4356883771@nixpkgs.nixlore.dev>
In-Reply-To: <524005@nixpkgs.nixlore.dev>
References: <524005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524005#pullrequestreview-4356883771
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

github ui is broken today.

you'll need to add this, I'm sure CI will complain about this

```suggestion
  __structuredAttrs = true;
  strictDeps = true;
```

I'd also use `install` instead of `mkdir`+`cp`, but, nit
