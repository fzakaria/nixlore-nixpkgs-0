From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ld-wrapper.sh: Fix the fix for #454199 & add a fast path to symlink resolution
Date: Thu, 22 Oct 2026 12:00:58 +0000
Message-ID: <566486.c6340219805@nixpkgs.nixlore.dev>
In-Reply-To: <566486@nixpkgs.nixlore.dev>
References: <566486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566486#issuecomment-6340219805
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ugh, I'm sorry. I assumed this was sufficiently reviewed, and was just waiting for a merge.

Should we revert this for now (as it's regressing more), or is this only wrong in a few (less) corner cases? And would either you or @spwhitton be up to sending a followup?
