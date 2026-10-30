From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arnis: 3.1.0 -> 3.3.0
Date: Fri, 30 Oct 2026 10:09:54 +0000
Message-ID: <578760.c6520188759@nixpkgs.nixlore.dev>
In-Reply-To: <578760@nixpkgs.nixlore.dev>
References: <578760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578760#issuecomment-6520188759
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nartsisss can you skip the two failing tests on darwin pls? (with `lib.optionals stdenv.hostPlatform.isDarwin`?
