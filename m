From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [25.11] pnpm: refactor fetchDeps and configHook to top-level attributes
Date: Thu, 18 Dec 2025 15:47:35 +0000
Message-ID: <472017.c3670930487@nixpkgs.nixlore.dev>
In-Reply-To: <472017@nixpkgs.nixlore.dev>
References: <472017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472017#issuecomment-3670930487
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think treewides are generally not backported. I don't know if there is any actual guideline in this regard though.

I don't think there are official guidelines either, but I've seen a few treewides being backported in order to not block automatic backports. The best example for this is https://github.com/NixOS/nixpkgs/pull/327796, but we also made a treewide pnpm backport in https://github.com/NixOS/nixpkgs/pull/374000.
Since we already have rebuilds for all pnpm packages, backporting the treewide is "free".

Maybe @wolfgangwalther can give some guidence on what is the preferred action.
