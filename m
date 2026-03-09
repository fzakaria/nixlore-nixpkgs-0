From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [bug][security] Repo for kubernetes-el has been compromised - this affects our package generation somehow?
Date: Mon, 09 Mar 2026 19:24:34 +0000
Message-ID: <498290.c4026183093@nixpkgs.nixlore.dev>
In-Reply-To: <498290@nixpkgs.nixlore.dev>
References: <498290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/498290#issuecomment-4026183093
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do not think there is anything needing to be done in Nixpkgs.  Versions in Nixpkgs point to old commits which seem to be before the hack.

Since the affected package is removed from MELPA, I also do not think there is anything needing to be done in emacs-overlay now.
