From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] texlive.withPackages: add withDocs, withSources and expose texliveFullWithDocs at top level
Date: Wed, 11 Mar 2026 08:50:48 +0000
Message-ID: <497867.c4037521327@nixpkgs.nixlore.dev>
In-Reply-To: <497867@nixpkgs.nixlore.dev>
References: <497867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497867#issuecomment-4037521327
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there some discussion somewhere on deprecating `texlive.combine`?

I have mentioned it a few times since introducing `texlive.withPackages`, because there's a lot of extra code to maintain compatibility with `texlive.combine` and it's all very ugly. I'll open a discussion, though. I am not sure myself how to deprecate it properly (starting with 26.05 or right after 26.05? etc etc).
