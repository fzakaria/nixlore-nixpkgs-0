From: "dpk" <dpk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nixosTests.mediawiki.postgresql
Date: Sat, 17 Jan 2026 08:51:17 +0000
Message-ID: <480903.c3762918124@nixpkgs.nixlore.dev>
In-Reply-To: <480903@nixpkgs.nixlore.dev>
References: <480903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/480903#issuecomment-3762918124
X-GitHub-Login: dpk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks maybe more like a bug in the test than a bug in the module. The Postgres test probably just needs to set a `database.passwordFile`
