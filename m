From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opensubdiv: reduce max build core count even more
Date: Sat, 25 Jul 2026 14:10:45 +0000
Message-ID: <545585.c5078793382@nixpkgs.nixlore.dev>
In-Reply-To: <545585@nixpkgs.nixlore.dev>
References: <545585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545585#issuecomment-5078793382
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There’s no level of parallelism that’s likely “safe”, it’s all probabilistic. What % of runs are you seeing fail at 16 and then at 12?
