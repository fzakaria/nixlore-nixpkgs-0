From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avro-cpp: 1.12.0 -> 1.12.2
Date: Fri, 06 Nov 2026 14:50:54 +0000
Message-ID: <578484.c6687676878@nixpkgs.nixlore.dev>
In-Reply-To: <578484@nixpkgs.nixlore.dev>
References: <578484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578484#issuecomment-6687676878
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> +  versionCheckProgram = "${placeholder "out"}/bin/avrogencpp";

why are you adding this back?

> + \ # The release tarball lacks cmake/avro-cpp-config.cmake.in

this is not true. which is why the following works...

> +    substituteInPlace cmake/avro-cpp-config.cmake.in --replace-fail \
