From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] postgresqlPackages.pg_jsonschema: init at 0.3.4
Date: Tue, 01 Dec 2026 08:25:38 +0000
Message-ID: <595493.r6127299120@nixpkgs.nixlore.dev>
In-Reply-To: <595493@nixpkgs.nixlore.dev>
References: <595493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595493#pullrequestreview-6127299120
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Most of the diff is from a `Cargo.lock` patch adding postgres 19 support to `pg_jsonschema`, upstream has a PR open already

I diffed the patch added here and the one in the upstream PR and they didn't match. Didn't bother to look further.

The PR says the patch is used in debian already, maybe we can pull the patch from there instead?
