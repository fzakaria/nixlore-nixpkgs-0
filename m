From: "Gliczy" <Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-26.05] fvs2: init at 0.1.5; bottles-unwrapped: add fvs2
Date: Mon, 25 May 2026 23:39:00 +0000
Message-ID: <524212.r4359273436@nixpkgs.nixlore.dev>
In-Reply-To: <524212@nixpkgs.nixlore.dev>
References: <524212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524212#pullrequestreview-4359273436
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails to build on `x86_64-linux` due to a failing test with `openldap`, a fix has already been merged in `staging` and a PR is open for `staging-26.05` https://github.com/NixOS/nixpkgs/pull/522648.
