From: "Macbucheron1" <Macbucheron1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] supabase-py: 2.27.2 -> 2.28.0
Date: Fri, 27 Feb 2026 12:59:11 +0000
Message-ID: <494511.c3972839488@nixpkgs.nixlore.dev>
In-Reply-To: <494511@nixpkgs.nixlore.dev>
References: <494511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494511#issuecomment-3972839488
X-GitHub-Login: Macbucheron1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @SuperSandro2000, as you suggested I 
- deleted the comments on relaxing uv version
- replaced `--replace-warn` by `--replace-fail`
- replaced `pytest-cov` by `pytest-cov-stub`
- deleted `pythonRelaxDeps = false;` in supabase
