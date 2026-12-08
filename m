From: "pedorich-n" <pedorich-n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] recyclarr: 8.8.1 -> 9.0.0
Date: Tue, 08 Dec 2026 13:12:42 +0000
Message-ID: <599235.c7518047189@nixpkgs.nixlore.dev>
In-Reply-To: <599235@nixpkgs.nixlore.dev>
References: <599235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599235#issuecomment-7518047189
X-GitHub-Login: pedorich-n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested on my personal instance:

```
Dec 08 21:45:31 recyclarr[84651]: [2026-12-08 21:45:31 DBG] Recyclarr Version: 9.0.0
Dec 08 21:45:35 recyclarr[84651]: [2026-12-08 21:45:35 DBG] Started ephemeral server at http://127.0.0.1:35643/
Dec 08 21:45:35 recyclarr[84651]: [2026-12-08 21:45:35 DBG] HTTP POST http://127.0.0.1:35643/api/v1/sync/jobs responded 202 in 607 ms
Dec 08 21:45:35 recyclarr[84651]: [2026-12-08 21:45:35 DBG] HTTP GET http://127.0.0.1:35643/api/v1/sync/jobs/b71aaf1e-e241-408e-9b6c-0326f6a53c66 responded 200 in 31 ms
Dec 08 21:45:36 recyclarr[84651]: [2026-12-08 21:45:36 DBG] HTTP GET http://127.0.0.1:35643/api/v1/sync/jobs/b71aaf1e-e241-408e-9b6c-0326f6a53c66 responded 200 in 2 ms
Dec 08 21:45:36 recyclarr[84651]: [2026-12-08 21:45:36 DBG] HTTP GET http://127.0.0.1:35643/api/v1/sync/jobs/b71aaf1e-e241-408e-9b6c-0326f6a53c66 responded 200 in 2 ms
Dec 08 21:45:36 recyclarr[84651]: [2026-12-08 21:45:36 DBG] HTTP GET http://127.0.0.1:35643/api/v1/sync/jobs/b71aaf1e-e241-408e-9b6c-0326f6a53c66 responded 200 in 3 ms
Dec 08 21:45:36 recyclarr[84651]: [2026-12-08 21:45:36 DBG] HTTP GET http://127.0.0.1:35643/api/v1/sync/jobs/b71aaf1e-e241-408e-9b6c-0326f6a53c66 responded 200 in 16 ms
Dec 08 21:45:36 recyclarr[84651]: [2026-12-08 21:45:36 DBG] HTTP GET http://127.0.0.1:35643/api/v1/sync/jobs/b71aaf1e-e241-408e-9b6c-0326f6a53c66/results responded 200 in 23 ms
Dec 08 21:45:37 recyclarr[84651]: [2026-12-08 21:45:37 DBG] HTTP GET http://127.0.0.1:35643/api/v1/diagnostics responded 200 in 9 ms
Dec 08 21:45:37 recyclarr[84651]: [2026-12-08 21:45:37 INF] Instance radarr-main finished with status Succeeded; changes: none
Dec 08 21:45:37 recyclarr[84651]: [2026-12-08 21:45:37 INF] Instance sonarr-main finished with status Succeeded; changes: none

```
