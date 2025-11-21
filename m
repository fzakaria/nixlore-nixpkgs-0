From: "ngavalas" <ngavalas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unzip: inline patch files from dead sources
Date: Fri, 21 Nov 2025 17:45:22 +0000
Message-ID: <463819.c3564040660@nixpkgs.nixlore.dev>
In-Reply-To: <463819@nixpkgs.nixlore.dev>
References: <463819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463819#issuecomment-3564040660
X-GitHub-Login: ngavalas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the commit noise -- forgot to `git add` the patch files (of course) in the process of making sure I was following all of the commit etiquette. One of those days. 😅 

edit: It occurred to me after making this PR that I don't actually know how many other packages do this (I only observed `unzip` failing for me yesterday):
```
 git:(unzip-rehome-patches) rg web.archive.org/web | wc -l
     209
```

Sign. Maybe there's a broader discussion to be had here; the intention isn't to single out the `unzip` package.
