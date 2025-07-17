From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] .github/PULL_REQUEST_TEMPLATE: shorten
Date: Thu, 17 Jul 2025 14:57:17 +0000
Message-ID: <425831.rc2213588563@nixpkgs.nixlore.dev>
In-Reply-To: <425831.rc2213294001@nixpkgs.nixlore.dev>
References: <425831@nixpkgs.nixlore.dev> <425831.rc2213294001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425831#discussion_r2213588563
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/created.yml b/.github/workflows/created.yml

I was actually wondering whether we should add something as a replacement for https://github.com/NixOS/nixpkgs/pull/425831/commits/2e1702889a30e176b706bc84ff162c2f9cdddfba to the footer, where it could potentially reach more users.

But I think all of that is controversial enough to be material for a different PR. I think it's sensible to enforce the current "+1" footer for *all* PRs, regardless of whether they use the template or not - especially considering that this part is entirely useless to read through while creating the PR itself.
