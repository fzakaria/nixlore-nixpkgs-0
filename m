From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gimp: 2.10.38 -> 3.0.4
Date: Fri, 03 Oct 2025 15:47:32 +0000
Message-ID: <448263.c3366245516@nixpkgs.nixlore.dev>
In-Reply-To: <448263@nixpkgs.nixlore.dev>
References: <448263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448263#issuecomment-3366245516
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks. Sounds good.

Though note that `gimp3` still does not support Darwin.

Also several packages have `gimp` in dependencies (e.g. gutenprint) so we might need to check if they still work with the change.
