From: "takeaship" <takeaship@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bws: fix SQLite linking
Date: Tue, 10 Nov 2026 14:57:38 +0000
Message-ID: <585525.c6770659896@nixpkgs.nixlore.dev>
In-Reply-To: <585525@nixpkgs.nixlore.dev>
References: <585525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585525#issuecomment-6770659896
X-GitHub-Login: takeaship
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@iamanaws Could you take a look when you have time? This fixes the `bws` build failure (`cannot find -lsqlite3`) caused by #537108.
