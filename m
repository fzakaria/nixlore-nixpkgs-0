From: "hraban" <hraban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sbcl: set __structuredAttrs and strictDeps
Date: Wed, 29 Apr 2026 18:41:59 +0000
Message-ID: <511170.c4346545707@nixpkgs.nixlore.dev>
In-Reply-To: <511170@nixpkgs.nixlore.dev>
References: <511170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511170#issuecomment-4346545707
X-GitHub-Login: hraban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @ofborg build sbclPackages.iolib stumpwm

it would be cool to have a comment atop / at the bottom of certain files just for ofborg which ofborg could scan and interpret, e.g. 

```
// @ofborg build stumpwm sbclPackages.iolib
```

The bot could then do a scan of every changed file , look for that comment, and interpret it as if it were posted as an explicit github comment. Am I missing something obvious or would that be nice? It would make the nixpkgs source code "ofborg aware", but only in comments.. seems ok ? What do you think, @7c6f434c ?
