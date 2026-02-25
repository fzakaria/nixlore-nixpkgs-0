From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] librep: fix build
Date: Wed, 25 Feb 2026 22:15:30 +0000
Message-ID: <493393.r3857293086@nixpkgs.nixlore.dev>
In-Reply-To: <493393@nixpkgs.nixlore.dev>
References: <493393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493393#pullrequestreview-3857293086
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Darwin probably just needs `gmp` as a library so you could try adding it  to the `buildInputs` to try to resolve it. But if it gets removed anyway it's fine to leave it broken for now.
