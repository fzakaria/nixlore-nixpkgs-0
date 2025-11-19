From: "unode" <unode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ansible-lint: build_failure: outdated dependency - ansible-compat>=25.8.0 not satisfied by version 25.1.5
Date: Wed, 19 Nov 2025 21:49:53 +0000
Message-ID: <460422.c3554765791@nixpkgs.nixlore.dev>
In-Reply-To: <460422@nixpkgs.nixlore.dev>
References: <460422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/460422#issuecomment-3554765791
X-GitHub-Login: unode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See the linked PR's with attempts to backport ansible-compat. 25.8.1 is passing, 25.8.2 needs additional cascading dependency updates.
