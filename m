From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mariadb: mark insecure
Date: Sun, 21 Jun 2026 20:34:35 +0000
Message-ID: <533963.c4763213761@nixpkgs.nixlore.dev>
In-Reply-To: <533963@nixpkgs.nixlore.dev>
References: <533963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533963#issuecomment-4763213761
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The problem with switching to the sqlite backend like this is that there is no migration process in place, so users will just observe their data magically disappear.

I'm not familiar with akonadi but don't users still manually have to enable the mariadb service to use it? I doubt many people did that and anyone who did should be able to figure out what happened and how to fix it.
I assume this backend change probably makes sense anyway, so this should be a fine change for the unstable channel.
