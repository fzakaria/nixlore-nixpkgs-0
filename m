From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildDunePackage: the OCaml compiler is being detected as a runtime dependency for some packages
Date: Thu, 05 Feb 2026 10:50:41 +0000
Message-ID: <484653.c3852756483@nixpkgs.nixlore.dev>
In-Reply-To: <484653@nixpkgs.nixlore.dev>
References: <484653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/484653#issuecomment-3852756483
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we want to keep the ocaml library but get rid of the ocaml compiler from the closures.
