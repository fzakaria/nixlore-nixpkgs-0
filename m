From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: grafana.offlineCache: fails with hash mismatch
Date: Sun, 15 Feb 2026 11:13:04 +0000
Message-ID: <490623.c3904232681@nixpkgs.nixlore.dev>
In-Reply-To: <490623@nixpkgs.nixlore.dev>
References: <490623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/490623#issuecomment-3904232681
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Further bisected to https://github.com/zlib-ng/zlib-ng/commit/be819413be8a284b1827437006c0859644d0c367
