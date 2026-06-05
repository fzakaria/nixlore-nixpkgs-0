From: "raiford" <raiford@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchers: add fetchFromHuggingFace
Date: Fri, 05 Jun 2026 00:57:38 +0000
Message-ID: <506303.c4627224696@nixpkgs.nixlore.dev>
In-Reply-To: <506303@nixpkgs.nixlore.dev>
References: <506303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506303#issuecomment-4627224696
X-GitHub-Login: raiford
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > @GaetanLepage According to this post it sounds like they have an LFS bridge that will maintain backwards compatibility if I understand correctly. https://huggingface.co/blog/xet-on-the-hub
> 
> That is only if you are using `git-xet` right? But I don't think in this case you can't really use that cli tool because reproducability, unless I am wrong.

I was mainly going off this comment from the blog post:
```
Everyone on your team should upgrade to hf_xet to get the full benefits, but legacy clients will stay compatible via the LFS Bridge.
```
