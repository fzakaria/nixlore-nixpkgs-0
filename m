From: "BronzeDeer" <BronzeDeer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vcluster: add shell completion files
Date: Fri, 01 May 2026 15:55:13 +0000
Message-ID: <501416.c4360187251@nixpkgs.nixlore.dev>
In-Reply-To: <501416@nixpkgs.nixlore.dev>
References: <501416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501416#issuecomment-4360187251
X-GitHub-Login: BronzeDeer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Have you considered using [`writableTmpDirAsHomeHook`](https://nixos.org/manual/nixpkgs/unstable/#writable-tmpdir-as-home.sh)?

I didn't know about that hook, thank you! I've amended my commit to use that instead
