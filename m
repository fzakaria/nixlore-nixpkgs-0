From: "SchweGELBin" <SchweGELBin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] supertuxkart-server: init at 1.5
Date: Fri, 27 Feb 2026 23:11:29 +0000
Message-ID: <494159.r3869504048@nixpkgs.nixlore.dev>
In-Reply-To: <494159@nixpkgs.nixlore.dev>
References: <494159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494159#pullrequestreview-3869504048
X-GitHub-Login: SchweGELBin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The logic itself looks good to me.
I haven't tested it though and I don't know wether this is the preferred way in nixpkgs.

While looking at it I noticed that this line could be simplified, it wasn't created or altered by you though.
```patch
- ++ lib.optionals stdenv.hostPlatform.isDarwin [
-   libsamplerate
- ]
+ ++ lib.optional stdenv.hostPlatform.isDarwin libsamplerate
```

I'd like to get another review on this but generally it looks good to me.
I'll approve this that another commiter can look at this.

Reviewed-by: SchweGELBin <SchweGELBin@users.noreply.github.com>
