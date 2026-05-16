From: "MithicSpirit" <MithicSpirit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zathura_core: set strictDeps, structuredAttrs, add versionCheckHook
Date: Sat, 16 May 2026 15:08:44 +0000
Message-ID: <520766.r4303807284@nixpkgs.nixlore.dev>
In-Reply-To: <520766@nixpkgs.nixlore.dev>
References: <520766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520766#pullrequestreview-4303807284
X-GitHub-Login: MithicSpirit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Can you please add `meta.mainProgram` to appease `versionCheckHook`? It works as-is, but prints out a warning.
