From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fetchurl: reuse lib.normalizeHashes
Date: Mon, 06 Oct 2025 18:04:59 +0000
Message-ID: <444328.c3373149051@nixpkgs.nixlore.dev>
In-Reply-To: <444328@nixpkgs.nixlore.dev>
References: <444328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444328#issuecomment-3373149051
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also just noticed that the [performance numbers](https://github.com/NixOS/nixpkgs/actions/runs/18105228931?pr=444328) of this change are quite bad, such as:

- gc.totalBytes: +2.3165%
- nrThunks: +3.4213%
- nrFunctionCalls: +6.4420%
