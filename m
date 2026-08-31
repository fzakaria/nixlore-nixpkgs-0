From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] r2modman: 3.2.18 -> 3.2.20
Date: Mon, 31 Aug 2026 20:39:41 +0000
Message-ID: <556060.c5484267177@nixpkgs.nixlore.dev>
In-Reply-To: <556060@nixpkgs.nixlore.dev>
References: <556060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556060#issuecomment-5484267177
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should be trimming devDependencies out before installation with `pnpm install --production`(including more flags because pnpm is weird. With the previous yarn-based build, this saves 550MB(#558519).
