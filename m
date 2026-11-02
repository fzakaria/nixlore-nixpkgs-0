From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: opencode: Fish completion script is truncated and produces a syntax error ("Unexpected end of string, quotes are not balanced")
Date: Mon, 02 Nov 2026 04:59:37 +0000
Message-ID: <582087.c6569452026@nixpkgs.nixlore.dev>
In-Reply-To: <582087@nixpkgs.nixlore.dev>
References: <582087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/582087#issuecomment-6569452026
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the same issue on my currently pinned flake. However, on current master this seems to be resolved for me (`aarch64-darwin`)

```console
 > fish -n result/share/fish/vendor_completions.d/opencode.fish
```

Could you confirm that?
