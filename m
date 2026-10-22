From: "HigherOrderLogic" <HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] changelogen: prune deps before installing
Date: Thu, 22 Oct 2026 02:39:44 +0000
Message-ID: <576943.c6331358068@nixpkgs.nixlore.dev>
In-Reply-To: <576943@nixpkgs.nixlore.dev>
References: <576943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576943#issuecomment-6331358068
X-GitHub-Login: HigherOrderLogic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You probably can reduce the size some more by doing `find dist -type f \( -name '*.cts' -or -name '*.mts' -or -name '*.ts' \) -delete` and `CI=true pnpm prune --prod` (though the latter usually fails during build, I'm not sure why).
