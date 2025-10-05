From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] erlang: simplify generic builder and overriding
Date: Sun, 05 Oct 2025 16:36:53 +0000
Message-ID: <448033.c3369171271@nixpkgs.nixlore.dev>
In-Reply-To: <448033@nixpkgs.nixlore.dev>
References: <448033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448033#issuecomment-3369171271
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- supercollider is failing on master, and thus blocking sonic-pi.
- Didn't test plausible runtime since its tests are failing on master due to a crash in clickhouse. 
- Didn't test akkoma as its tests are IFD.
