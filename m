From: "Notarin" <Notarin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/modules: expanded error message when no options defined
Date: Mon, 18 May 2026 03:10:24 +0000
Message-ID: <512256.c4473898363@nixpkgs.nixlore.dev>
In-Reply-To: <512256@nixpkgs.nixlore.dev>
References: <512256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512256#issuecomment-4473898363
X-GitHub-Login: Notarin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> but I don't think we need that. It's just two assertions, so there's no need to generalize their logic

But we do a string substition in the error itself which it is checking against? There's no way to check equivalence without substition, the error will be different across runs. Not unless- Right the test tests only once so I can just hard code the one example it tests against, you're right....
