From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zen-browser: init at 1.19.5b
Date: Fri, 06 Mar 2026 12:34:25 +0000
Message-ID: <496647.c4011498336@nixpkgs.nixlore.dev>
In-Reply-To: <496647@nixpkgs.nixlore.dev>
References: <496647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496647#issuecomment-4011498336
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Vendoring `surfer.json` is probably the best in this case as I was told just now that using `builtins.readFile` doesn't work on fetched attributes.
