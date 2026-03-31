From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] easycrypt,easycrypt-runtest: migrate to by-name, add ? overrides
Date: Tue, 31 Mar 2026 20:08:14 +0000
Message-ID: <493045.r4039823395@nixpkgs.nixlore.dev>
In-Reply-To: <493045@nixpkgs.nixlore.dev>
References: <493045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493045#pullrequestreview-4039823395
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This change is wrong. Picking the correct default version of the `why3` package must be done outside of the package definition: users of the package that want to give a custom `why3` argument do not want it to be _corrected_ as done here.
