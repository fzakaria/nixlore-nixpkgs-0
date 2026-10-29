From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] n8n: fix pnpmDeps.hash
Date: Thu, 29 Oct 2026 01:47:42 +0000
Message-ID: <580341.c6485619305@nixpkgs.nixlore.dev>
In-Reply-To: <580341@nixpkgs.nixlore.dev>
References: <580341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580341#issuecomment-6485619305
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Problem:
> Package payloads there may contain JSONC, which fails the fetcher's JSON metadata normalization. Generated bin shims also contain build-directory paths, so retaining links makes the fixed-output derivation non-reproducible.

What v5 does:
> redirects virtual-store materialization to a temporary directory and archives only the content-addressable store and its metadata.
