From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openblas: disable zblas3 test on i686
Date: Wed, 24 Jun 2026 12:43:06 +0000
Message-ID: <534853.c4789398524@nixpkgs.nixlore.dev>
In-Reply-To: <534853@nixpkgs.nixlore.dev>
References: <534853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534853#issuecomment-4789398524
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we should figure out *why* this broke. Tests exist for a reason and this implies to me that there is some kind of performance regression?

OTOH we could also simply decide to not care about i686-linux. In that case I'd prefer to explicitly disable all tests to signify this non-support.
