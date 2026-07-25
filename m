From: "c2fc2f" <c2fc2f@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/neo4j: add ssl.policies.<name>.enable
Date: Sat, 25 Jul 2026 18:04:19 +0000
Message-ID: <451958.c5079725403@nixpkgs.nixlore.dev>
In-Reply-To: <451958@nixpkgs.nixlore.dev>
References: <451958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451958#issuecomment-5079725403
X-GitHub-Login: c2fc2f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does this need a release notes entry?

Theoretically, when they made that change on their end in Neo4J, it was a breaking change, but it's been that way for at least a year now, so we've had to set it manually in `extraServerConfig`. I'm not sure if a note is needed in the NixOS release notes for this change, since it just adds an option without causing any breaking changes.
