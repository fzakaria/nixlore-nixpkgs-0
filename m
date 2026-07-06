From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postgresqlPackages.vectorchord: disable avx512vnni support
Date: Mon, 06 Jul 2026 17:13:19 +0000
Message-ID: <538998.c4895617358@nixpkgs.nixlore.dev>
In-Reply-To: <538998@nixpkgs.nixlore.dev>
References: <538998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538998#issuecomment-4895617358
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, this is breaking an Immich test because that is using an older version of vectorchord and this doesn't apply :/
Not critical, it's just the test afaik, but I'll see if it's an easy fix
