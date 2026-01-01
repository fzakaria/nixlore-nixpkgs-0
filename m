From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] isabelle: 2025 -> 2025-1
Date: Thu, 01 Jan 2026 13:46:41 +0000
Message-ID: <474227.c3703711662@nixpkgs.nixlore.dev>
In-Reply-To: <474227@nixpkgs.nixlore.dev>
References: <474227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474227#issuecomment-3703711662
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Managed to make it override, had a look at how `isabelle` builds vampire under `src/Pure/Admin/component_vampire.scala` and [this](https://github.com/sempiternal-aurora/nixpkgs/commit/a74f4d9e406183b8dd9bd513ae44b851602d8a87) should replicate that, relying on the changes in #475823
