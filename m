From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord: fetch distros at build time
Date: Mon, 20 Apr 2026 17:22:55 +0000
Message-ID: <507728.c4282895728@nixpkgs.nixlore.dev>
In-Reply-To: <507728@nixpkgs.nixlore.dev>
References: <507728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507728#issuecomment-4282895728
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Scrumplex Thanks a lot for your kinds words and the review

You can more easily see the diff here: https://github.com/NixOS/nixpkgs/compare/d3d5ced49bf0bbe57aadee2bebb7237ea002e6e5..1e2617e1a9530bfbe29228c4e1c6e1e8cfd8a6af

The only remaining concern is:

> One annoying thing: `openssl_1_1` is obv marked as insecure, so canary/dev will need `NIXPKGS_ALLOW_INSECURE=1` or add `openssl-1.1.1w` to `permittedInsecurePackages`
> 
> This is upstream Discord shipping native modules linked against openssl 1.1, not something I can really fix here, open to ideas if anyone has a cleaner approach

From: https://github.com/NixOS/nixpkgs/pull/507728#issuecomment-4273607243

If anyone has any ideas on a better approach please let me know

Other than that, I think everything else is done
