From: "nyabinary" <nyabinary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libreoffice: import upstream patch in the hope to fix unpacking flakyness
Date: Thu, 17 Sep 2026 23:47:06 +0000
Message-ID: <564332.c5722765624@nixpkgs.nixlore.dev>
In-Reply-To: <564332@nixpkgs.nixlore.dev>
References: <564332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564332#issuecomment-5722765624
X-GitHub-Login: nyabinary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't understand the question. You mean at the runtime? This is a buildtime-only `fonts.conf`, it was never used post-build

Huh I see yeah I mean at runtime LibreOffice Writer like searching up the fonts directly and actually using them. Ignore me then (why does LibreOffice need a buildtime-only font configuration if it doesn't actually need them/use them for runtime?)
