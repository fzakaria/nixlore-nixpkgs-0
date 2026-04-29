From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neo4j: 2026.02.2 -> 2026.06.0
Date: Wed, 29 Apr 2026 12:14:29 +0000
Message-ID: <501810.c4343548876@nixpkgs.nixlore.dev>
In-Reply-To: <501810@nixpkgs.nixlore.dev>
References: <501810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501810#issuecomment-4343548876
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current unstable version neo4j 2026.02.2 has a problem:

Neo4j’s 2026.02.3 release note says:

> “If you experienced any issues in 2026.02.2 with accessing Browser, we recommend upgrading to resolve this issue.”

And I cannot access the /browser service on the current unstable neo4j service. You get this: {"errors":[{"code":"Neo.ClientError.Request.Invalid","message":"Not Found"}]}
