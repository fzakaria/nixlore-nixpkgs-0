From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extension-update: Fix usage of experimental Nix features
Date: Mon, 21 Jul 2025 01:41:10 +0000
Message-ID: <427027.r3036308227@nixpkgs.nixlore.dev>
In-Reply-To: <427027@nixpkgs.nixlore.dev>
References: <427027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427027#pullrequestreview-3036308227
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Given the existing approach, I think that ensuring that that the updateScript actually works for all configurations is desirable.

(Re the "attribute 'system' in selection path 'system' not found": "system" is an alias, do you happen to have those disabled? Definitely agree with the change though.)

Reviewed-by: mdaniels5757 <mdaniels5757@users.noreply.github.com>
