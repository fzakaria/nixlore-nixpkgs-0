From: "c2fc2f" <c2fc2f@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/neo4j: add ssl.policies.<name>.enable
Date: Fri, 31 Jul 2026 21:39:42 +0000
Message-ID: <451958.rc3693518365@nixpkgs.nixlore.dev>
In-Reply-To: <451958.rc3692735695@nixpkgs.nixlore.dev>
References: <451958@nixpkgs.nixlore.dev> <451958.rc3692735695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451958#discussion_r3693518365
X-GitHub-Login: c2fc2f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/neo4j.nix b/nixos/modules/services/databases/neo4j.nix

And as you can see in their code, it only adds it to the policy list when the policy is enabled

https://github.com/neo4j/neo4j/blob/eccd584a64d468af3daeab421478fe78567c518f/community/ssl/src/main/java/org/neo4j/ssl/config/SslPolicyLoader.java#L144-L152
