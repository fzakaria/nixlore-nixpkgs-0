From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deno: 2.9.2 -> 2.9.3
Date: Sun, 19 Jul 2026 17:19:11 +0000
Message-ID: <543396.c5016663170@nixpkgs.nixlore.dev>
In-Reply-To: <543396@nixpkgs.nixlore.dev>
References: <543396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543396#issuecomment-5016663170
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The x86_64-linux and aarch64-darwin look good enough. The deno tests also build on x86_64-linux. What is missing is a build on aarch64-linux, and exactly that fails on nixpkgs-review-gha with unknown cause: https://github.com/Mynacol/nixpkgs-review-gha/actions/runs/29685453736/job/88196207231. I'm retrying it again.
