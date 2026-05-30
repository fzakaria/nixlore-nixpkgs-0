From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pacemaker: enable strictDeps, add versionCheckHook, add manpages
Date: Sat, 30 May 2026 11:32:49 +0000
Message-ID: <509354.c4582688413@nixpkgs.nixlore.dev>
In-Reply-To: <509354@nixpkgs.nixlore.dev>
References: <509354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509354#issuecomment-4582688413
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I looked a bit deeper into why these xml/xslt tools were needed and in the end I (optionally) added the manpages to the build - in which case the `libxml2` and `libxslt` inputs are needed in the `nativeBuildInputs`.
