From: "pineapplehunter" <pineapplehunter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] circt: 1.138.0 -> 1.139.0
Date: Wed, 14 Jan 2026 02:32:03 +0000
Message-ID: <478584.c3747411433@nixpkgs.nixlore.dev>
In-Reply-To: <478584@nixpkgs.nixlore.dev>
References: <478584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478584#issuecomment-3747411433
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 The new version introduces Python scripts in the output, which are causing build failure in the fixup phase on darwin platforms.
I opened a PR to fix this. #479911
