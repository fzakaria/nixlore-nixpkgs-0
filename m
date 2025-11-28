From: "42LoCo42" <42LoCo42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neo4j_4: init at 4.4.46
Date: Fri, 28 Nov 2025 19:46:27 +0000
Message-ID: <465533.c3590225828@nixpkgs.nixlore.dev>
In-Reply-To: <465533@nixpkgs.nixlore.dev>
References: <465533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465533#issuecomment-3590225828
X-GitHub-Login: 42LoCo42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@AkechiShiro I like the idea that we abort if NEO4J_HOME isn't set!
Defaulting to the system-wide location seems a bit better suited for a module that would also ensure correct permissions, otherwise we just get the same crash.
