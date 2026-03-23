From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt5.qtbase: fix mysql support for cross builds
Date: Mon, 23 Mar 2026 14:44:50 +0000
Message-ID: <492858.c4111175931@nixpkgs.nixlore.dev>
In-Reply-To: <492858@nixpkgs.nixlore.dev>
References: <492858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492858#issuecomment-4111175931
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The patch and supporting changes make sense to me and nothing looks dangerous in terms of regressing `__structuredAttrs` support - if you want me to try a `structuredAttrs` / cross build it'll take a while for my build machine to free up.
