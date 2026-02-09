From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo: Add Fish shell completions, generate others from source when possible
Date: Mon, 09 Feb 2026 09:46:09 +0000
Message-ID: <469996.c3870615887@nixpkgs.nixlore.dev>
In-Reply-To: <469996@nixpkgs.nixlore.dev>
References: <469996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469996#issuecomment-3870615887
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I did not build it as I didn't want to build all of staging, but it did eval fine

Before merging this, someone should test the build. One can use a common merge base between nixpkgs-unstable / staging and than test on this base rather the git merge to avoid going through the mass rebuild
