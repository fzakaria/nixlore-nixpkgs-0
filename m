From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: do not define gtk_modules in darwin
Date: Fri, 24 Oct 2025 23:55:40 +0000
Message-ID: <454842.r3379214872@nixpkgs.nixlore.dev>
In-Reply-To: <454842@nixpkgs.nixlore.dev>
References: <454842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454842#pullrequestreview-3379214872
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I agree with the change.

Note that it will not solve all issues with Darwin FF for now because there's a crash in PNG encoder observed on aarch64 (but not on x86_64-darwin): #454734 #453372

Reviewed-by: booxter <booxter@users.noreply.github.com>
