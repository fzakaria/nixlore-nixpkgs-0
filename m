From: "sweenu" <sweenu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lldap: allow automatic creation of a local database
Date: Thu, 08 Jan 2026 19:37:20 +0000
Message-ID: <474570.c3725390395@nixpkgs.nixlore.dev>
In-Reply-To: <474570@nixpkgs.nixlore.dev>
References: <474570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474570#issuecomment-3725390395
X-GitHub-Login: sweenu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let me know what you think. I tried to stay close to what other modules do while supporting sqlite and mariadb and without introducing backward incompatibilities.

At first, I had made the database username and db name configurable, but I think for a first iteration this is enough.

I made the `database_url` nullable as someone might want to define their configuration through en ENV variable, in which case, we wouldn't want it in our config file as well.
