From: "ilkecan" <ilkecan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prettier-plugin-astro: init at 0.14.1
Date: Thu, 12 Feb 2026 11:45:16 +0000
Message-ID: <478434.r3790457889@nixpkgs.nixlore.dev>
In-Reply-To: <478434@nixpkgs.nixlore.dev>
References: <478434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478434#pullrequestreview-3790457889
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

[CI evaluation](https://github.com/NixOS/nixpkgs/actions/runs/20857566199/job/59928332605?pr=478434) failed for this PR:
```
...
       > evaluation warning: pnpm.configHook: The package attribute is deprecated. Use the top-level pnpmConfigHook attribute instead
       > evaluation warning: pnpm.fetchDeps: The package attribute is deprecated. Use the top-level fetchPnpmDeps attribute instead
```
so `nixpkgs-review` doesn't work right now.

I added the changes to possibly fix the evaluation and some other improvements.
