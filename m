From: "Letgamer" <Letgamer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neo4j_4: init at 4.4.46
Date: Fri, 28 Nov 2025 18:52:58 +0000
Message-ID: <465533.c3590138011@nixpkgs.nixlore.dev>
In-Reply-To: <465533@nixpkgs.nixlore.dev>
References: <465533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465533#issuecomment-3590138011
X-GitHub-Login: Letgamer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Besides the nitpicks and improvements neo4j fails to start for me:
> 
> Yep, that's to be expected. To actually run Neo4j, one must at least set NEO4J_HOME to a writable directory. I might add a corresponding NixOS module or adapt the one we currently have to also support this edition.

at least add a comment then, I'm not sure what the correct procedure here is, is it the same case with the regular neo4j package?
