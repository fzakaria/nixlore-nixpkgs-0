From: "janTatesa" <janTatesa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lucide: init at 0.541.0
Date: Mon, 25 Aug 2025 17:34:21 +0000
Message-ID: <436766.c3221141284@nixpkgs.nixlore.dev>
In-Reply-To: <436766@nixpkgs.nixlore.dev>
References: <436766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436766#issuecomment-3221141284
X-GitHub-Login: janTatesa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am trying to package it in such a way that it gets build. I figured out that to build you need pnpm and nodejs_24. Then you need to run `pnpm install; pnpm build:outline-icons; pnpm build:font`. I tried to put these commands in installPhase but it complains there isn't package.json
