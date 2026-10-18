From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doit: modernize
Date: Sun, 18 Oct 2026 20:45:56 +0000
Message-ID: <522810.c6254943193@nixpkgs.nixlore.dev>
In-Reply-To: <522810@nixpkgs.nixlore.dev>
References: <522810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522810#issuecomment-6254943193
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh i see what happened there, it's my bad. The `finalPackage` does not like the `overridePythonAttrs`, i overlooked that! Fixed in https://github.com/NixOS/nixpkgs/pull/575745
