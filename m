From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sketchybar-app-font: 2.0.51 -> 2.0.52
Date: Mon, 26 Jan 2026 15:05:50 +0000
Message-ID: <484046.c3800061227@nixpkgs.nixlore.dev>
In-Reply-To: <484046@nixpkgs.nixlore.dev>
References: <484046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484046#issuecomment-3800061227
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Those annoying platform-dependent hash mismatches are caused by a different handling of casing by Linux and MacOS.
I fear that the only solution is to patch the sources to get rid of the problematic instances.
