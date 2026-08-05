From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions.appindicator: Hardcode gjs path
Date: Wed, 05 Aug 2026 22:35:05 +0000
Message-ID: <540374.r4869363683@nixpkgs.nixlore.dev>
In-Reply-To: <540374@nixpkgs.nixlore.dev>
References: <540374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540374#pullrequestreview-4869363683
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- Diff LGTM
- Verified that both `gnomeExtensions.appindicator` and `nixosTests.gnome-extensions` build on `x86_64-linux`
- Reproduced the error without the changes in this PR and cannot reproduce the error anymore with the changes in this PR on `x86_64-linux`
- Verified that the app indicator of `stremio-linux-shell` shows up as expected with this extension activated on `x86_64-linux`

Thanks!

Reviewed-by: thunze <thunze@users.noreply.github.com>
