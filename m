From: "ipetkov" <ipetkov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] photoprism: 260728-bbde8f452 -> 260919-28c46a116
Date: Mon, 12 Oct 2026 18:42:55 +0000
Message-ID: <565342.c6130430145@nixpkgs.nixlore.dev>
In-Reply-To: <565342@nixpkgs.nixlore.dev>
References: <565342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565342#issuecomment-6130430145
X-GitHub-Login: ipetkov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay turns out trying to reuse photoprism's script to download models results in a non-reproducible artifact (which fails with the FOD hash). Not sure if their CDN is injecting something or maybe the script is using the output of getting the current date. Rather than try to patch that out I switched back to explicitly downloading the models directly which should fix the hash mismatches
