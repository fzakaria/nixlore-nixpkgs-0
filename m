From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux: Adjust config to allow booting of installer ISO on ppc64
Date: Tue, 03 Feb 2026 22:43:10 +0000
Message-ID: <486572.c3844149161@nixpkgs.nixlore.dev>
In-Reply-To: <486572@nixpkgs.nixlore.dev>
References: <486572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486572#issuecomment-3844149161
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Welp. I don't quite get why this is necessary (and it's hard to understand without being able to see early boot logs & without a serial port), but it *definitely* fixes booting one of these weird ISOs from USB. Booting from DVD still gets stuck, but I don't have a good idea for how to debug what's going on there…
