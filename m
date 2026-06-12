From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rustical: 0.12.15 -> 0.13.1
Date: Fri, 12 Jun 2026 11:04:16 +0000
Message-ID: <531003.r4485043248@nixpkgs.nixlore.dev>
In-Reply-To: <531003@nixpkgs.nixlore.dev>
References: <531003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531003#pullrequestreview-4485043248
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

diff: https://github.com/lennart-k/rustical/compare/v0.12.15...v0.13.1

Built on `x86_64-linux`, `aarch64-linux` and `x86_64-darwin`. Tested the module briefly in a VM. Update and bind changes LGTM.

> Wondering if we should assert hard, so we don't get competing settings (the default bind and the enduser host/port). Users will have to adapt their reverse proxy setup.

Hard failing is probably better since users might ignore the warning otherwise? The warning kinda seems redundant since the options are already gone.

Reviewed-by: Hythera <Hythera@users.noreply.github.com>
