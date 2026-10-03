From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] metaphlan: init at 4.2.4
Date: Sat, 03 Oct 2026 18:29:39 +0000
Message-ID: <504118.c5972186036@nixpkgs.nixlore.dev>
In-Reply-To: <504118@nixpkgs.nixlore.dev>
References: <504118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504118#issuecomment-5972186036
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> To use this package, users should manually specify the database location, because otherwise it will try to automatically download the DB to `/nix/store`, which is read-only.

Can we set a default in the wrapper to make it easier to use or adjust the code?
