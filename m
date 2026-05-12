From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] otpclient: 4.2.0 -> 5.1.1; libcotp: 3.1.1 -> 4.1.0
Date: Tue, 12 May 2026 21:13:01 +0000
Message-ID: <514497.r4276288140@nixpkgs.nixlore.dev>
In-Reply-To: <514497@nixpkgs.nixlore.dev>
References: <514497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514497#pullrequestreview-4276288140
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Please update `libcotp` to version `4.1.0` to fix the failure on `darwin`. The `postPatch` phase has been redundant since version `3.0.0` and can safely be removed.
