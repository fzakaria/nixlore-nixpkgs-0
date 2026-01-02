From: "bstanderline" <bstanderline@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: postgresql: not possible to upgrade from postgres 16 to 17 (new default on NixOS 25.11)
Date: Fri, 02 Jan 2026 16:34:41 +0000
Message-ID: <476263.c3705737768@nixpkgs.nixlore.dev>
In-Reply-To: <476263@nixpkgs.nixlore.dev>
References: <476263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476263#issuecomment-3705737768
X-GitHub-Login: bstanderline
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now you've got 16 working again, your postgresql.conf file should now point to a valid file. You can swap back to 17 and, without running garbage collection, run pg_upgrade

My question was: What was your process of upgrading your system from 25.05 -> 25.11?
