From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gegl: enable strictDeps
Date: Sun, 31 May 2026 11:43:37 +0000
Message-ID: <509618.c4586584738@nixpkgs.nixlore.dev>
In-Reply-To: <509618@nixpkgs.nixlore.dev>
References: <509618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509618#issuecomment-4586584738
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Seemed to work, but not when building another system - will have to look into it.

For reference, I was building on a system with `strictDepsByDefault` and for that we also need https://github.com/NixOS/nixpkgs/pull/526301 , otherwise `babl` can't run `vapigen` and then it's not found by `gegl`.
