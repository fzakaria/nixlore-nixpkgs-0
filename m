From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scantpaper: init at 3.0.6
Date: Mon, 04 May 2026 19:43:46 +0000
Message-ID: <504660.r4222965829@nixpkgs.nixlore.dev>
In-Reply-To: <504660@nixpkgs.nixlore.dev>
References: <504660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504660#pullrequestreview-4222965829
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Looks like CI lints are unhappy:

> - Attribute `pkgs.scantpaper` is a new package with `__structuredAttrs` unset or set to `false`.
>   Please enable `__structuredAttrs = true;` in pkgs/by-name/sc/scantpaper/package.nix.
>  (NPV-166)
> This PR introduces additional instances of discouraged patterns as listed above. Please fix them before merging.

Otherwise, LGTM! I just successfully scanned something with it. Nice work =)
