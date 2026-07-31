From: "c2fc2f" <c2fc2f@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/neo4j: add ssl.policies.<name>.enable
Date: Fri, 31 Jul 2026 21:27:13 +0000
Message-ID: <451958.rc3693464847@nixpkgs.nixlore.dev>
In-Reply-To: <451958.rc3692735695@nixpkgs.nixlore.dev>
References: <451958@nixpkgs.nixlore.dev> <451958.rc3692735695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451958#discussion_r3693464847
X-GitHub-Login: c2fc2f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/neo4j.nix b/nixos/modules/services/databases/neo4j.nix

After reading the Neo4j documentation carefully, I realized that disabling the policy simply means it is no longer taken into account at all, so we might as well just not set it in the first place
