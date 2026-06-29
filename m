From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python{2,3}Packages.pythonImportChecksHook: use a "clean" $PYTHONPATH
Date: Mon, 29 Jun 2026 23:24:59 +0000
Message-ID: <458558.c4838379589@nixpkgs.nixlore.dev>
In-Reply-To: <458558@nixpkgs.nixlore.dev>
References: <458558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458558#issuecomment-4838379589
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

prior art

* https://github.com/NixOS/nixpkgs/pull/257527

There are simply too many packages that break if the default behavior is changed to not include the check inputs. I think it makes sense to add a new e.g. `pythonImportsRuntimeCheck` that can be migrated to instead
