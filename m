From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emmylua-ls: 0.22.0 -> 0.23.0
Date: Sun, 10 May 2026 06:44:19 +0000
Message-ID: <518531.c4414652638@nixpkgs.nixlore.dev>
In-Reply-To: <518531@nixpkgs.nixlore.dev>
References: <518531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518531#issuecomment-4414652638
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build is failing because of #511154.
The packages don't use the `cargoHash` from `emmylua-ls`.
