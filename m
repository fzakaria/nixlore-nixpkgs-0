From: "kleinbem" <kleinbem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] monologue: init at 0.4.1
Date: Tue, 24 Nov 2026 19:54:59 +0000
Message-ID: <587620.c7142773146@nixpkgs.nixlore.dev>
In-Reply-To: <587620@nixpkgs.nixlore.dev>
References: <587620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587620#issuecomment-7142773146
X-GitHub-Login: kleinbem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thx, I added meta.changelog. skipped versionCheckHook since monologue has no --version or --help flag and does not embed a version string in the binary, --smoke-test is the only CLI flag
