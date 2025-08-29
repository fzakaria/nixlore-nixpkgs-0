From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ISSUE_TEMPLATE: add the package request stub
Date: Fri, 29 Aug 2025 19:19:43 +0000
Message-ID: <434609.c3237981417@nixpkgs.nixlore.dev>
In-Reply-To: <434609@nixpkgs.nixlore.dev>
References: <434609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434609#issuecomment-3237981417
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also: does GFM allow us to use our standard [one-sentence-per-line](https://github.com/NixOS/nixpkgs/blob/master/doc/README.md?rgh-link-date=2025-08-20T18%3A07%3A24Z#one-sentence-per-line) style here? (I know sometimes GFM treats newlines as actual line-breaks, while other times it behaves like normal markdown).
>
> If so, I'd prefer we use that formatting style throughout.
> -- https://github.com/NixOS/nixpkgs/pull/434609#discussion_r2288924148

Sadly, it seems the answer is "no":

https://github.com/user-attachments/assets/223f9c5a-46ec-46fb-9410-5ef1d3875332

I wonder if we could use one of yml's multiline string syntaxes to auto-join the linebreaks though? e.g. `>-`?

Otherwise, I guess we will just **not** have nicely formatted markdown, either in the ymal or in the rendered form. My preference would be to have the bad formatting in code, and the render appear as intended.
