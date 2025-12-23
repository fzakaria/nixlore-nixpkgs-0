From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "fetchgit: take `postCheckout` to allow gathering revision and commit metadata without leaving `.git`"
Date: Tue, 23 Dec 2025 19:34:57 +0000
Message-ID: <473619.c3687759320@nixpkgs.nixlore.dev>
In-Reply-To: <473619@nixpkgs.nixlore.dev>
References: <473619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473619#issuecomment-3687759320
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think that the solution is to add fetchTags, given this is a non backward compatible change.
