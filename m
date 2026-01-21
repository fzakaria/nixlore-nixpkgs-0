From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coreutils: 9.8 -> 9.9
Date: Wed, 21 Jan 2026 16:14:15 +0000
Message-ID: <460517.c3779280430@nixpkgs.nixlore.dev>
In-Reply-To: <460517@nixpkgs.nixlore.dev>
References: <460517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460517#issuecomment-3779280430
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suppose it's OK that we removed `chcon` and `runcon` from our (default) `coreutils`?

EDIT: the expression has `selinuxSupport ? false` so it's at least expectable from that point of view, so I guess we'll see.
