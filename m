From: "mrene" <mrene@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] importNpmLock: fix handling of git url
Date: Fri, 31 Oct 2025 03:08:14 +0000
Message-ID: <456663.c3471126791@nixpkgs.nixlore.dev>
In-Reply-To: <456663@nixpkgs.nixlore.dev>
References: <456663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456663#issuecomment-3471126791
X-GitHub-Login: mrene
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Overall I'm very happy to see more testing added here. Looks good overall! `builtins.fetchGit` requires restricted eval which for very good reason is not allowed in nixpkgs CI. This particular test can be removed.

Ah I see. Is there any way to mark the tests so they're skipped by CI but keep them so they can be run by whomever is making future changes?
