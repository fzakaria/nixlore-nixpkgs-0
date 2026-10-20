From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] more big security rebuilds to pull with cacert update
Date: Tue, 20 Oct 2026 17:28:16 +0000
Message-ID: <576481.c6296986848@nixpkgs.nixlore.dev>
In-Reply-To: <576481@nixpkgs.nixlore.dev>
References: <576481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576481#issuecomment-6296986848
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure about [`curl`](https://github.com/NixOS/nixpkgs/pull/574057), as it has more rebuilds:
> linux 55727, darwin 39931

vs. cacert's
> linux 48522, darwin 34273

(and I didn't look at how much they overlap)
