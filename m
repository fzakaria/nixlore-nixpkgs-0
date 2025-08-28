From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] linux-pam: fix platform checks for audit/logind
Date: Thu, 28 Aug 2025 08:41:18 +0000
Message-ID: <432924.c3232524257@nixpkgs.nixlore.dev>
In-Reply-To: <432924@nixpkgs.nixlore.dev>
References: <432924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432924#issuecomment-3232524257
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh indeed, its `pythonOnBuildForHost.interpreter` pulling libuuid (which is `util-linuxMinimal` in a trenchcoat), but its pulled via `llvm` -> `libxml2` -> `python3`, and python3 support on libxml is also conditional...
