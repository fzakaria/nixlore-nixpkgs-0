From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pnpm_11: 11.18.0 -> 11.20.0
Date: Mon, 03 Aug 2026 22:31:37 +0000
Message-ID: <548223.c5172442579@nixpkgs.nixlore.dev>
In-Reply-To: <548223@nixpkgs.nixlore.dev>
References: <548223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548223#issuecomment-5172442579
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [pnpm/pnpm@`v11.20.0` (release)](https://github.com/pnpm/pnpm/releases/tag/v11.20.0)
> 
> Appears to have a security fix

Sounds like the registry change could affect our hashes, not necessarily in nixpkgs, but for people who are using registries. I think @Scrumplex uses it, can you check it?

(I can't wait for the source built pnpm 12 where we have the chance to patch these out)
