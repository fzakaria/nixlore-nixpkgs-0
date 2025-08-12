From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: radicale: Should be packaged as Python library, rather than application, to allow adding plugins
Date: Tue, 12 Aug 2025 15:43:33 +0000
Message-ID: <433040.c3179922071@nixpkgs.nixlore.dev>
In-Reply-To: <433040@nixpkgs.nixlore.dev>
References: <433040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/433040#issuecomment-3179922071
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It should be a Python package

No need for that. It only needs to provide `passthru.withPlugins`, see e.g. the poetry package.
