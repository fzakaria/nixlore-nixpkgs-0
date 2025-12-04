From: "baileylu121" <baileylu121@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.literalExpression: tag generated code blocks with `nix`, add usage example and describe function arg; lib.literalCode: init
Date: Thu, 04 Dec 2025 21:38:49 +0000
Message-ID: <467878.c3614430229@nixpkgs.nixlore.dev>
In-Reply-To: <467878@nixpkgs.nixlore.dev>
References: <467878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467878#issuecomment-3614430229
X-GitHub-Login: baileylu121
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Forgive me for the nit, but could you swap the order of the two commits? Even though `literalCode` isn't technically used in the first commit, it's still feels odd to refer to it when it doesn't exist yet.

Will do, had it this way because in my mind it made more sense to have the backing implementation there first and then the public facing API on top.
