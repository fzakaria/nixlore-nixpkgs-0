From: "Ladas552" <Ladas552@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mermaid-ascii: init at 1.6.1
Date: Sat, 17 Oct 2026 05:06:16 +0000
Message-ID: <562626.r5556322935@nixpkgs.nixlore.dev>
In-Reply-To: <562626@nixpkgs.nixlore.dev>
References: <562626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562626#pullrequestreview-5556322935
X-GitHub-Login: Ladas552
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I had to remove `passthru.tests.render` so it works on my end, but the package works perfectly fine.

You should fix the failling lint check tho
```
 Last 4 log lines:
       > - Attribute `pkgs.mermaid-ascii` is a new package with `__structuredAttrs` unset or set to `false`.
       >   Please enable `__structuredAttrs = true;` in pkgs/by-name/me/mermaid-ascii/package.nix.
       >  (https://github.com/NixOS/nixpkgs-vet/wiki/NPV-166)
       > This PR introduces additional instances of discouraged patterns as listed above. Please fix them before merging.
```
just add `__structuredAttrs = true;`

Reviewed-by: Ladas552 <Ladas552@users.noreply.github.com>
