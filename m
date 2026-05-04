From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] polymc: init at 8.2-unstable-2026-10-29
Date: Mon, 04 May 2026 20:38:14 +0000
Message-ID: <461881.c4374309201@nixpkgs.nixlore.dev>
In-Reply-To: <461881@nixpkgs.nixlore.dev>
References: <461881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461881#issuecomment-4374309201
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They are aware of the `__structredAttrs` issue. You're probably on an outdated nixpkgs-vet: https://github.com/NixOS/nixpkgs-vet/pull/214#issue-4206138648 0.3.0 should error as shown in CI.
