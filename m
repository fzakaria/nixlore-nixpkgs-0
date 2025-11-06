From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive: fix ls-R reproducibility by sorting file listings
Date: Thu, 06 Nov 2025 23:04:42 +0000
Message-ID: <450834.c3499746616@nixpkgs.nixlore.dev>
In-Reply-To: <450834@nixpkgs.nixlore.dev>
References: <450834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450834#issuecomment-3499746616
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unsure if there were other changes but seems like this PR doesn't currenty build on top of the main branch:

```
fabian@fabian-desktop ~/.c/n/p/nixpkgs ((eb9287c3)) [1]> nix build .#texlive.combined.scheme-infraonly
error: Cannot build '/nix/store/c093xh78jip8025315kslkv0hrn53kir-texlive-combined-infraonly-2025.20250703-texmfdist.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/vfkyiscyv3h7wdrgks9ha8khspplazq8-texlive-combined-infraonly-2025.20250703-texmfdist
       Last 2 log lines:
       > created 124 symlinks in user environment
       > mktexlsr: unknown option `--sort', try --help if you need it.
       For full logs, run:
         nix log /nix/store/c093xh78jip8025315kslkv0hrn53kir-texlive-combined-infraonly-2025.20250703-texmfdist.drv
error: Cannot build '/nix/store/n14rkmnjxbwxyz3hs7z053dazh3qsvpq-texlive-combined-infraonly-2025.20250703.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/n8bsbn78kcr8y0v1f7a37xxqmi4rqd0f-texlive-combined-infraonly-2025.20250703
```
