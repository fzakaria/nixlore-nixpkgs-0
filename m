From: "JuneStepp" <JuneStepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ankiAddons.buildAnkiAddon: enable strictDeps
Date: Wed, 28 Jan 2026 19:05:47 +0000
Message-ID: <484722.c3813318446@nixpkgs.nixlore.dev>
In-Reply-To: <484722@nixpkgs.nixlore.dev>
References: <484722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484722#issuecomment-3813318446
X-GitHub-Login: JuneStepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does the same apply here?: #484712

No, because `passthru` is already in `extendDrvArgs` and being merged with `// passthru`.
