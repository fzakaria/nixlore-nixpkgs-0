From: "h0nIg" <h0nIg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "stdenv: pURL implementation (#421125)"
Date: Sun, 19 Oct 2025 12:45:28 +0000
Message-ID: <453322.c3419639577@nixpkgs.nixlore.dev>
In-Reply-To: <453322@nixpkgs.nixlore.dev>
References: <453322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453322#issuecomment-3419639577
X-GitHub-Login: h0nIg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm confused by the commit message:
> 
> > This reverts commit [h0nIg@5427115](https://github.com/h0nIg/nixpkgs/commit/54271156702fc3a3f5d156df567a2a4a274bac6b), reversing
> > changes made to [h0nIg@88ee2ac](https://github.com/h0nIg/nixpkgs/commit/88ee2ac331edc3ce9f9df92aaf824592473ed868).
> 
> The second commit seems very much unrelated. What am I missing?
> 
> Please clarify the reason for the revert in the commit message, aka refer to the cases that were broken for Eval.

it is the revert based on the latest master which i had locally (88ee2ac). This was the result of a standard `git revert SHA -m 1`
