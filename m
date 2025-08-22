From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql.tests.postgresql.postgresql-backup-all: fix random dump
Date: Fri, 22 Aug 2025 18:04:21 +0000
Message-ID: <433969.c3215191277@nixpkgs.nixlore.dev>
In-Reply-To: <433969@nixpkgs.nixlore.dev>
References: <433969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433969#issuecomment-3215191277
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Needed to add a new option to the module, because otherwise the "all" case was not reproducible either. We could also just use `pgdumpOptions` for `pg_dumpall`, but since the option description explicitly mentions not to, I wasn't sure about that. We need to backport this to 25.05, otherwise those tests will stay broken.
> 
> That being said, if we're OK with "breaking" this promise and using the `pgdumpOptions` for the "all" case as well, I would like that more.

@Scrumplex @Ma27 any opinion on this?
