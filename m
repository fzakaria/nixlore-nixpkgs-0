From: "paveg" <paveg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aqua: 2.62.2 -> 2.67.0-lock.0
Date: Wed, 18 Nov 2026 13:03:39 +0000
Message-ID: <589456.c6979360644@nixpkgs.nixlore.dev>
In-Reply-To: <589456@nixpkgs.nixlore.dev>
References: <589456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589456#issuecomment-6979360644
X-GitHub-Login: paveg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the PR! However, `v2.67.0-lock.0` is a pre-release upstream, and nixpkgs generally only packages stable releases (the updateScript's version regex also excludes pre-releases). aqua has already been updated to `2.66.1` in #589477, and @r-ryantm will pick up `2.67.0` once it's released as stable.
