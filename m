From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modrinth-app-unwrapped: 0.21.6 -> 0.24.0
Date: Fri, 04 Dec 2026 23:04:09 +0000
Message-ID: <590449.c7426662120@nixpkgs.nixlore.dev>
In-Reply-To: <590449@nixpkgs.nixlore.dev>
References: <590449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590449#issuecomment-7426662120
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So I have applied the security label to this pr since this fixes the Minecraft RCE zero day.

In that case we don't *have* to depend on the pnpm update. Since we are relaxing pnpm it builds with the older version just fine and seems to function properly.
