From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.smtml: enable bitwuzla support
Date: Fri, 27 Feb 2026 12:32:13 +0000
Message-ID: <493005.c3972721296@nixpkgs.nixlore.dev>
In-Reply-To: <493005@nixpkgs.nixlore.dev>
References: <493005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493005#issuecomment-3972721296
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

after a quick glance here https://github.com/formalsec/smtml/blob/b8cd5fd7ec70a71d4f82fba73feef2ff72a09903/dune-project#L46 smtml supports couple other solver backends

i think the best way is to add flags like `enableZ3` `enableCVC5` `enableAltErgo` etc. with default values to bring in the optional deps

i wont block on this, but this should at least be addressed in a future pr
