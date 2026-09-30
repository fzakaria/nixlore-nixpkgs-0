From: "ahoneybun" <ahoneybun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] immich: 2.7.5 -> 3.0.1
Date: Wed, 30 Sep 2026 18:38:21 +0000
Message-ID: <539560.c5917416541@nixpkgs.nixlore.dev>
In-Reply-To: <539560@nixpkgs.nixlore.dev>
References: <539560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539560#issuecomment-5917416541
X-GitHub-Login: ahoneybun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I will say that I would rather not have to apply a workaround like this https://github.com/NixOS/nixpkgs/issues/544172#issuecomment-5558405243 to apply updates to a supported release like 26.05. I would also not like to add this package to a list of insecure packages to avoid it either. 

I also think any time that we can remove a postPatch from the package it is worth making the change to make it easier to sync with the upstream project.
