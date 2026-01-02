From: "bstanderline" <bstanderline@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: postgresql: not possible to upgrade from postgres 16 to 17 (new default on NixOS 25.11)
Date: Fri, 02 Jan 2026 16:24:08 +0000
Message-ID: <476263.c3705719636@nixpkgs.nixlore.dev>
In-Reply-To: <476263@nixpkgs.nixlore.dev>
References: <476263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476263#issuecomment-3705719636
X-GitHub-Login: bstanderline
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like GC has deleted the configuration file that PSQL16 was using. You may be able to manually set your system to use PSQL16 by specifiying services.postgresql.package. Once you've got both 16 and 17, you can use pg_upgrade to upgrade your cluster. 

How did you upgrade from 25.05 to 25.11?
