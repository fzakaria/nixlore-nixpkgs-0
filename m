From: "Diax170" <Diax170@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bezel: 1.0.0 -> 1.1.0, nixos/bezel: init
Date: Wed, 01 Jul 2026 11:21:38 +0000
Message-ID: <534821.c4853856821@nixpkgs.nixlore.dev>
In-Reply-To: <534821@nixpkgs.nixlore.dev>
References: <534821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534821#issuecomment-4853856821
X-GitHub-Login: Diax170
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay I removed the `enableUdevRules` option as it was already the default behavior (again I have a local snapshot in case of rollbacks). I also added example packages in `extraPackages`
