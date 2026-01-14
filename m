From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] runtimeShellPackage: drop
Date: Wed, 14 Jan 2026 10:54:53 +0000
Message-ID: <474932.c3748954877@nixpkgs.nixlore.dev>
In-Reply-To: <474932@nixpkgs.nixlore.dev>
References: <474932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474932#issuecomment-3748954877
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed misspelling, i think it nice to have one source of truth for runtime shell, but it was almost unused and in most cases people use just bash or bashNonInteractive. When we may change runtime shell to something else having it as separate attribute is valuable, but for now its just rarely used alias
