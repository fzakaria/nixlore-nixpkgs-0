From: "mpscholten" <mpscholten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.ihp: pin to hasql 1.10
Date: Wed, 13 May 2026 13:40:28 +0000
Message-ID: <505221.c4441591320@nixpkgs.nixlore.dev>
In-Reply-To: <505221@nixpkgs.nixlore.dev>
References: <505221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505221#issuecomment-4441591320
X-GitHub-Login: mpscholten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sternenseemann the issue is caused by us not listing the missing modules in `other-modules` (still figuring out why this was not catched by CI earlier). A fix is on its way and will be released as ihp-ide v1.5.1 on hackage in a few minutes.

Should we bump ihp-ide to v1.5.1 in https://github.com/NixOS/nixpkgs/pull/519795 right away or just wait until the next normal hackage bump?
