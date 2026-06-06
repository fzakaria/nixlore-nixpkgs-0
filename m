From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Moving `format` to `pyproject`
Date: Sat, 06 Jun 2026 20:07:03 +0000
Message-ID: <515974.c4640226334@nixpkgs.nixlore.dev>
In-Reply-To: <515974@nixpkgs.nixlore.dev>
References: <515974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/515974#issuecomment-4640226334
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To all the folks looking at this thread doing cleanups, thank you for your work! Might I also suggest that during your migrations you include `__structuredAttrs = true;` in your changes? That is an additional tree-wide effort (https://github.com/NixOS/nixpkgs/issues/205690) that we would appreciate help with.
