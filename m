From: "FineFindus" <FineFindus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hieroglyphic: remove package
Date: Fri, 25 Jul 2025 20:13:12 +0000
Message-ID: <428414.c3120211057@nixpkgs.nixlore.dev>
In-Reply-To: <428414@nixpkgs.nixlore.dev>
References: <428414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428414#issuecomment-3120211057
X-GitHub-Login: FineFindus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The package being out of date is mainly because of this issue not being fixed: https://github.com/FineFindus/Hieroglyphic/issues/40

I'm happy to accept PRs fixing the issue :)

>  Should we just turn off the MacOS builds or should we try to somehow deal with the conflicting filename issue by deleting one of the two.

Deleting one of the files will break the application, so I would recommend turning off the macOS builds.
Should I adapt this PR, or do you want to do in a separate one?
