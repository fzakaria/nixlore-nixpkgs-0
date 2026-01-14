From: "PatrickDaG" <PatrickDaG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/homebox: set TMPDIR to fix uploading attachments/images
Date: Wed, 14 Jan 2026 16:41:28 +0000
Message-ID: <479022.r3661640426@nixpkgs.nixlore.dev>
In-Reply-To: <479022@nixpkgs.nixlore.dev>
References: <479022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479022#pullrequestreview-3661640426
X-GitHub-Login: PatrickDaG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I'll be honest I'm still somewhat opposed to this PR. It feels like a bad idea to just set HOME and TMPDIR.

I think with the no_tmp_dir connection string option we can fix the upload problems without having to move the tmpdir or having to clean up ourselves.

Setting HOME also feels off, because I don't want random stuff that has nothing to do with homebox, such as go or whatever in this case, to write into the homebox directory. But then again only homebox is ran using this environment so maybe I'm in the wrong here, I'm not sure.

Sorry for the many complaints and thank you for your work. This should hopefully be my last blocker.
