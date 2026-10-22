From: "MiSawa" <MiSawa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] paseo: 0.11.4 -> 0.12.0
Date: Thu, 22 Oct 2026 08:40:16 +0000
Message-ID: <576010.c6336533488@nixpkgs.nixlore.dev>
In-Reply-To: <576010@nixpkgs.nixlore.dev>
References: <576010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576010#issuecomment-6336533488
X-GitHub-Login: MiSawa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@adamcstephens Hi, thanks for updating the package! It looks like it now requires  `npm run postinstall`, which [applies patches to the dependencies](https://github.com/getpaseo/paseo/blob/main/scripts/postinstall-patches.mjs) (nixpkgs installs with `--ignore-scripts`, so it is skipped). Without that step, paseo crashes in the workspace views in mobile mode (i.e. when the browser width is narrow).
