From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.djvulibre-python: rename from djvulibre-python, fix metadata
Date: Thu, 06 Aug 2026 23:57:54 +0000
Message-ID: <549941.c5210109605@nixpkgs.nixlore.dev>
In-Reply-To: <549941@nixpkgs.nixlore.dev>
References: <549941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549941#issuecomment-5210109605
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dansbandit I changed the following:
- use a direct alias, which will be automatically converted in the future
- fixed `python-package.nix` entry
- squashed your commit & fix name
- remove the no longer needed `dontCheckPythonMetadata = true;`
