From: "ShadowRZ" <ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xperifirm: init at 5.8.1
Date: Wed, 30 Sep 2026 13:00:33 +0000
Message-ID: <499538.c5911808168@nixpkgs.nixlore.dev>
In-Reply-To: <499538@nixpkgs.nixlore.dev>
References: <499538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499538#issuecomment-5911808168
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If it does not require GTK 2 anymore I am happy to take another look, otherwise i think we must close this PR.

@toastal Mono doesn't require GTK2, and will fallback to a builtin colorscheme if it don't have GTK2 in the library path. A causal running shows that it looks ok with Mono's builtin color scheme (it's also a light scheme), so I guess GTK2 is fine to be dropped.

(From https://github.com/NixOS/nixpkgs/pull/499538#discussion_r4129295289)
