From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libreoffice: import upstream patch in the hope to fix unpacking flakyness
Date: Fri, 18 Sep 2026 05:54:14 +0000
Message-ID: <564332.c5725812813@nixpkgs.nixlore.dev>
In-Reply-To: <564332@nixpkgs.nixlore.dev>
References: <564332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564332#issuecomment-5725812813
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> LibreOffice expected fonts

I think there are other contexts where metric-compatible replacements for ClearType fonts are useful, so

> be installed

is more a thing for a module. 

But wrapper changes should not cause any large rebuilds, so if there is a patch to add fonts in the wrapper without breaking access to already-provided fonts in exotic user environments, sure, why not.
