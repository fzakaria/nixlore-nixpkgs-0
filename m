From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages: unify and fix packages using R CMD config --ldflags
Date: Thu, 16 Jul 2026 00:17:57 +0000
Message-ID: <542307.c4986596640@nixpkgs.nixlore.dev>
In-Reply-To: <542307@nixpkgs.nixlore.dev>
References: <542307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542307#issuecomment-4986596640
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is probably the culprit: #527320
> `R CMD config --ldflags` didn't have `-ldeflate`, but now it does.

Hmm, but if it's propagated then this wouldn't be an issue?
