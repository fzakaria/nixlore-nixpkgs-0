From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] postgresqlPackages.documentdb{,_distributed}: init at 0.108-0-unstable-2025-08-27
Date: Sun, 24 Aug 2025 20:22:06 +0000
Message-ID: <436566.c3218355017@nixpkgs.nixlore.dev>
In-Reply-To: <436566@nixpkgs.nixlore.dev>
References: <436566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436566#issuecomment-3218355017
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * Anything needed to define "required other extensions"?

We'd need a mechanism to do that, which would need to be invented first. I'd like to see one, if you're interested to work on it, that would be great. Given that `documentdb` seems to be the first extension that needs quite a few deps, that might be the right time to do it.
