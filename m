From: "cmm" <cmm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnome{38,40,41,42,43,44,45,46,47}Extensions: drop
Date: Sun, 04 Oct 2026 10:51:49 +0000
Message-ID: <567532.c5979191035@nixpkgs.nixlore.dev>
In-Reply-To: <567532@nixpkgs.nixlore.dev>
References: <567532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567532#issuecomment-5979191035
X-GitHub-Login: cmm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@thunze @jtojnar I realize keeping extension catalogs for old shell versions indefinitely would not be a good idea, but expiry should take into account non-NixOS users.  Ubuntu LTS versions, for example, are LTS, and now people who use home-manager-atop-nixpkgs-unstable on top of the still-totally-supported Ubuntu 22.04 (and which the corporate IT will not let them upgrade, natch) are screwed for no apparent good reason.  like, what exact problem does this removal solve?
