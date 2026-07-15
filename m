From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onnxruntime: 1.26.0 -> 1.27.1
Date: Wed, 15 Jul 2026 05:50:49 +0000
Message-ID: <541892.c4977325348@nixpkgs.nixlore.dev>
In-Reply-To: <541892@nixpkgs.nixlore.dev>
References: <541892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541892#issuecomment-4977325348
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At least some of these failures are due to tests timing out while running many in parallel, I'll re-run them individually to double check. E.g. `colmap` passes when run in isolation.
