From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pnpm_10_29_2: security issues < 10.33.4
Date: Fri, 03 Jul 2026 09:11:43 +0000
Message-ID: <535580.c4874647461@nixpkgs.nixlore.dev>
In-Reply-To: <535580@nixpkgs.nixlore.dev>
References: <535580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/535580#issuecomment-4874647461
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are only 2 remaining packages, all the others have been fixed on unstable and 26.11.

`cherry-studio` (cc @xiaoxiangmoe) and `vikunja-desktop` (cc @kolaente) both crash with newer `pnpm_10`, it either needs a patch to bump electron-builder, or we wait for an upstream fix, or just override `pnpm_10_29_2` to remove the vulnerability warning, or drop the package. I'll let maintainers decide what they want to do, feel free to ping me for a review.
