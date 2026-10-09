From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pnpmBuildHook: Fix pnpmFlags location, clarify argument segmentation
Date: Fri, 09 Oct 2026 19:10:32 +0000
Message-ID: <550875.c6087524116@nixpkgs.nixlore.dev>
In-Reply-To: <550875@nixpkgs.nixlore.dev>
References: <550875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550875#issuecomment-6087524116
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just noticed that `pnpmFlags` is now documented as "currently the same as `pnpmBuildFlags`, but might be used by other hooks in the future" on `master` (new since https://github.com/NixOS/nixpkgs/pull/567490). It would probably makes sense to update that.
