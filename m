From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [25.11] pocket-id: fix CVE-2026-43983, 1.15.0 -> 1.16.0
Date: Sun, 17 May 2026 09:38:47 +0000
Message-ID: <519749.c4470179698@nixpkgs.nixlore.dev>
In-Reply-To: <519749@nixpkgs.nixlore.dev>
References: <519749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519749#issuecomment-4470179698
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Strange, the aarch64-darwin failure is due to a FOD hash mismatch in pnpm-deps: https://github.com/gepbird/nixpkgs-review-gha/actions/runs/25962801520/job/76320976616#step:6:709
