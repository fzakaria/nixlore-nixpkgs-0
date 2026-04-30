From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] [python-updates] major updates 2026-01-21
Date: Thu, 30 Apr 2026 22:31:03 +0000
Message-ID: <482364.c4356604931@nixpkgs.nixlore.dev>
In-Reply-To: <482364@nixpkgs.nixlore.dev>
References: <482364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482364#issuecomment-4356604931
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why? You probably broke all netbox plugins with this, because the versions now on unstable, and soon nixpkgs-26.05, require netbox 4.5, ~~which doesn't exist for nixpkgs yet.~~ EDIT: unnoticed to me got merged a few weeks ago
