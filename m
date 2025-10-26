From: "panchoh" <panchoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stellarium, qt6Packages.qxlsx: fix build and migrate stellarium to pkgs/by-name
Date: Sun, 26 Oct 2025 19:38:24 +0000
Message-ID: <454427.c3448855969@nixpkgs.nixlore.dev>
In-Reply-To: <454427@nixpkgs.nixlore.dev>
References: <454427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454427#issuecomment-3448855969
X-GitHub-Login: panchoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@magicquark, it seems that your last batch of commits have still some mix of the `by/name` migration and the update to `qt6` (both on the same commit).

Remember @bjornfor’s tip:
> (pkgs/by-name commits should be non-functional changes.)

Also, I’d suggest to put the fix first and the path migration second, since it it is preferrable to migrate something that actually builds.

Thanks again!
