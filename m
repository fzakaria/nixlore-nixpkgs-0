From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-26.05] libsoup_3: fix several CVEs
Date: Sun, 06 Sep 2026 11:40:20 +0000
Message-ID: <560471.r5125197063@nixpkgs.nixlore.dev>
In-Reply-To: <560471@nixpkgs.nixlore.dev>
References: <560471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560471#pullrequestreview-5125197063
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- Change should be acceptable for the release
- After rebasing on the merge base between`upstream/release-26.05` and `upstream/staging-26.05` (8b6d0ac8759bbc2499386ef5bcd7f11ee7f7ff52 at the time of writing) on `x86_64-linux`:
  - Verified that `libsoup_3` builds
  - Verified that all tests apart from HSTS tests still pass when setting `doCheck = true` (HSTS tests are currently expected to fail, see the comment above `doCheck`)
  - Verified that `gnome-maps` (reverse dependency of `libsoup_3`) still builds
  - Verified basic functionality of `gnome-maps` (specifically those that require libsoup)

Reviewed-by: thunze <thunze@users.noreply.github.com>
