From: "DESPsyched" <DESPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.kafka-python: re-init at 2.3.2
Date: Fri, 12 Jun 2026 07:55:35 +0000
Message-ID: <441688.c4688898418@nixpkgs.nixlore.dev>
In-Reply-To: <441688@nixpkgs.nixlore.dev>
References: <441688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441688#issuecomment-4688898418
X-GitHub-Login: DESPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Switching `parsedmarc` to `kafka-python` is a bit tedious since it first requires the package to not be broken. Dropping `kafka-python-ng` would also be blocked on that.

The fix for it is in v9.11.0 (see [commit](https://github.com/domainaware/parsedmarc/commit/5d816a4e56d9206c613de92725405137b5ce62bf)), which removes the `msgraph-core` dependency entirely by relying on `mailsuite` v2.0.0 (not in nixpkgs yet). cc. @talyz
