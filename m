From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: PURL fetcher introduction
Date: Fri, 24 Oct 2025 19:33:11 +0000
Message-ID: <454333.c3444642208@nixpkgs.nixlore.dev>
In-Reply-To: <454333@nixpkgs.nixlore.dev>
References: <454333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454333#issuecomment-3444642208
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Arnout Engelen ***@***.***> writes:

> I agree it's all still rather speculative. I wish we had a way to mark structures as 'experimental', to make it easier to merge while signaling that we reserve the right to change things later.

Given that we /know/ we'll need to at some point identify dependencies we don't know about at eval time, though, it's not really an experiment, is it?  We already know this can't be the ultimate solution, and that we'll instead need some sort of build-time recording of PURLs (perhaps to a dedicated output?).
