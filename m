From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: man-db/groff: manpages rendering much slower after recent nixpkgs bump
Date: Wed, 29 Apr 2026 20:13:06 +0000
Message-ID: <513348.c4347198524@nixpkgs.nixlore.dev>
In-Reply-To: <513348@nixpkgs.nixlore.dev>
References: <513348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/513348#issuecomment-4347198524
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I opened a PR that reverts the problematic commit from upstream and seems to fix the issue completely: https://github.com/NixOS/nixpkgs/pull/514839.
