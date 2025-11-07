From: "ruuda" <ruuda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] squashfsTools: 4.7.2 -> 4.7.3
Date: Fri, 07 Nov 2025 19:52:17 +0000
Message-ID: <459013.r3436057841@nixpkgs.nixlore.dev>
In-Reply-To: <459013@nixpkgs.nixlore.dev>
References: <459013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459013#pullrequestreview-3436057841
X-GitHub-Login: ruuda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I verified that it builds on `x86-64` Linux, and that `mksquashfs -version` works, so so far LGTM.

However, with the amount of rebuilds, it should probably target staging. Is there a way to tell r-ryantm to do that?

Reviewed-by: ruuda <ruuda@users.noreply.github.com>
