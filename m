From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] replaceVarsWith: properly set pname, version
Date: Fri, 05 Jun 2026 09:28:44 +0000
Message-ID: <528305.c4630078722@nixpkgs.nixlore.dev>
In-Reply-To: <528305@nixpkgs.nixlore.dev>
References: <528305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528305#issuecomment-4630078722
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we decided against using `lib.trivial.release` or something similar for now since it would require some parts of the release process to happen on staging. This would cause a lot of packages to be rebuilt when the version changes. (see #517985 and #490979).
