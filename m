From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] mattermostLatest: 10.11.2 -> 10.12.0
Date: Sat, 20 Sep 2025 18:44:22 +0000
Message-ID: <441656.c3315167154@nixpkgs.nixlore.dev>
In-Reply-To: <441656@nixpkgs.nixlore.dev>
References: <441656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441656#issuecomment-3315167154
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed that this version of Mattermost cannot run from a Nix shell due to non-writable in-store configuration file. Is this a regression?
