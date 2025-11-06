From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] toml-test: init at 1.6.0; taplo: add test
Date: Thu, 06 Nov 2025 08:30:57 +0000
Message-ID: <458692.c3495847053@nixpkgs.nixlore.dev>
In-Reply-To: <458692@nixpkgs.nixlore.dev>
References: <458692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458692#issuecomment-3495847053
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`taplo.tests.toml-test` failed on `x86_64-darwin` due to timeouts since the darwin gha runner is really slow unfortunately. tested the build on the darwin community builder and it passed, so it should be fine
