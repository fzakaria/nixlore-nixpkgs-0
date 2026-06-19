From: "lveneris" <lveneris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] helium: init at 0.20.3
Date: Fri, 19 Jun 2026 16:58:31 +0000
Message-ID: <498572.c4753438159@nixpkgs.nixlore.dev>
In-Reply-To: <498572@nixpkgs.nixlore.dev>
References: <498572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498572#issuecomment-4753438159
X-GitHub-Login: lveneris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had to add `stripRoot` awareness to `update.mjs` for some of the helium dependencies, but now that's fixed, I have successfully completed my first automated upgrade using `update.mjs`. This should greatly reduce the required maintenance effort of the new package.
