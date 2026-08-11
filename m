From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] junicode: 2.222 -> 2.226
Date: Tue, 11 Aug 2026 11:06:11 +0000
Message-ID: <518553.r4905543185@nixpkgs.nixlore.dev>
In-Reply-To: <518553@nixpkgs.nixlore.dev>
References: <518553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518553#pullrequestreview-4905543185
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Sorry for the wait, the update looks fine to me.

(Incidentally: I think the better approach is to have the fonts symlinked from/to `$out` and `$tex` outputs so that fontconfig picks them up even within TeX Live, rather than patching. Well, that's the theory at least. A symlink is fine.)

Reviewed-by: xworld21 <xworld21@users.noreply.github.com>
