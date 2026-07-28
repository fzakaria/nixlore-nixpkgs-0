From: "malte-v" <malte-v@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] n2n: 3.0 -> 3.1.1
Date: Tue, 28 Jul 2026 01:50:31 +0000
Message-ID: <524317.c5098988593@nixpkgs.nixlore.dev>
In-Reply-To: <524317@nixpkgs.nixlore.dev>
References: <524317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524317#issuecomment-5098988593
X-GitHub-Login: malte-v
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

can you remove the no-auto-update? it was originally added because I thought 3.1.1 was a pre-release (it is marked like that on github) and automatic PRs kept getting created for it, but it seems to be widely in use: https://repology.org/project/n2n/versions
