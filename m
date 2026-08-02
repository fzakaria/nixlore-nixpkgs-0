From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: avoid massive chain of optionalAttrs
Date: Sun, 02 Aug 2026 09:47:10 +0000
Message-ID: <542082.c5156953599@nixpkgs.nixlore.dev>
In-Reply-To: <542082@nixpkgs.nixlore.dev>
References: <542082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542082#issuecomment-5156953599
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But it means we still have to allocate each attribute in the intermediary attrset, and is a memory regression.

Could you provide some data on how the 3 different approaches (status quo, this PR, "inherit as much as possible unconditionally") compare on memory and other metrics?

Inheriting unconditionally is a clear improvement for maintainability, so I'd like to see how it really compares before rejecting it.
