From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.findlib: drop compiler references from built closures
Date: Thu, 25 Jun 2026 12:54:16 +0000
Message-ID: <534051.c4799437376@nixpkgs.nixlore.dev>
In-Reply-To: <534051@nixpkgs.nixlore.dev>
References: <534051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534051#issuecomment-4799437376
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't really get what is the benefit we get in practice by removing this?

the closure size should be WAY smaller (1/5 ~ 1/20 the current size or even smaller) for most ocaml derivations (with a few exceptions, esp. if a package's dependency is built without findlib hook)
