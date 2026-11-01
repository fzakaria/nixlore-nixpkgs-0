From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/meta: remove pname fallback in lib.getExe
Date: Sun, 01 Nov 2026 23:23:33 +0000
Message-ID: <581840.c6565444989@nixpkgs.nixlore.dev>
In-Reply-To: <581840@nixpkgs.nixlore.dev>
References: <581840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581840#issuecomment-6565444989
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I reworded the original warning to a `throw`. It simply amounted to removing the sentence about the pending removal, along with a `s/warning/error/`. I also snuck in a `(prime)` for added legibility
