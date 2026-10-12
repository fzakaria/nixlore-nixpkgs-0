From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {dftd4,multicharge,simple-dftd3}: allow ILP64 math
Date: Mon, 12 Oct 2026 09:27:48 +0000
Message-ID: <571347.c6121485929@nixpkgs.nixlore.dev>
In-Reply-To: <571347@nixpkgs.nixlore.dev>
References: <571347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571347#issuecomment-6121485929
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I suppose in that case it is maybe better to drop ILP64 for TBLite, as it is not supported upstream?

Yes, it probably is. Any patch that we produce also needs to be maintained (and tested extensively). That should rather be done upstream.
