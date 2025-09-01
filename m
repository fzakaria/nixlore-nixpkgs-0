From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] rocmPackages.rocminfo: don't propagate python3
Date: Mon, 01 Sep 2025 17:14:43 +0000
Message-ID: <438399.c3242957873@nixpkgs.nixlore.dev>
In-Reply-To: <438399@nixpkgs.nixlore.dev>
References: <438399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438399#issuecomment-3242957873
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
Sep 01 02:07:29 ofborg-core01 evaluation-filter[3326223]: 2025-09-01T02:07:29.075386Z  INFO ofborg::tasks::evaluationfilter: Found NixOS/nixpkgs#438399 to be interesting because of Edited
Sep 01 02:07:38 ofborg-core01 evaluation-filter[3326223]: 2025-09-01T02:07:38.647769Z  INFO ofborg::tasks::evaluationfilter: PR is not open (NixOS/nixpkgs#438399)
Sep 01 02:07:39 ofborg-core01 evaluation-filter[3326223]: 2025-09-01T02:07:39.884219Z  INFO ofborg::tasks::evaluationfilter: Found NixOS/nixpkgs#438399 to be interesting because of Reopened
Sep 01 02:07:46 ofborg-core01 evaluation-filter[3326223]: 2025-09-01T02:07:46.480775Z  INFO ofborg::tasks::evaluationfilter: Not interesting: NixOS/nixpkgs#438399 because of Unknown
Sep 01 02:08:48 ofborg-core01 evaluation-filter[3326223]: 2025-09-01T02:08:48.904200Z  INFO ofborg::tasks::evaluationfilter: Not interesting: NixOS/nixpkgs#438399 because of Unknown
Sep 01 02:10:58 ofborg-core01 evaluation-filter[3326223]: 2025-09-01T02:10:58.089968Z  INFO ofborg::tasks::evaluationfilter: Not interesting: NixOS/nixpkgs#438399 because of Edited
Sep 01 02:11:00 ofborg-core01 evaluation-filter[3326223]: 2025-09-01T02:11:00.660061Z  INFO ofborg::tasks::evaluationfilter: Not interesting: NixOS/nixpkgs#438399 because of Edited
Sep 01 02:11:18 ofborg-core01 evaluation-filter[3326223]: 2025-09-01T02:11:18.559562Z  INFO ofborg::tasks::evaluationfilter: Not interesting: NixOS/nixpkgs#438399 because of Edited
Sep 01 02:12:19 ofborg-core01 evaluation-filter[3326223]: 2025-09-01T02:12:19.596050Z  INFO ofborg::tasks::evaluationfilter: Not interesting: NixOS/nixpkgs#438399 because of Unknown
Sep 01 02:12:20 ofborg-core01 evaluation-filter[3326223]: 2025-09-01T02:12:20.125867Z  INFO ofborg::tasks::evaluationfilter: Not interesting: NixOS/nixpkgs#438399 because of Unknown
Sep 01 02:12:21 ofborg-core01 evaluation-filter[3326223]: 2025-09-01T02:12:21.153174Z  INFO ofborg::tasks::evaluationfilter: Not interesting: NixOS/nixpkgs#438399 because of Unknown
Sep 01 02:12:21 ofborg-core01 evaluation-filter[3326223]: 2025-09-01T02:12:21.432410Z  INFO ofborg::tasks::evaluationfilter: Not interesting: NixOS/nixpkgs#438399 because of Unknown
Sep 01 02:12:22 ofborg-core01 evaluation-filter[3326223]: 2025-09-01T02:12:22.740926Z  INFO ofborg::tasks::evaluationfilter: Not interesting: NixOS/nixpkgs#438399 because of Unknown
Sep 01 02:12:23 ofborg-core01 evaluation-filter[3326223]: 2025-09-01T02:12:23.689853Z  INFO ofborg::tasks::evaluationfilter: Not interesting: NixOS/nixpkgs#438399 because of Unknown
Sep 01 02:12:24 ofborg-core01 evaluation-filter[3326223]: 2025-09-01T02:12:24.648058Z  INFO ofborg::tasks::evaluationfilter: Not interesting: NixOS/nixpkgs#438399 because of Unknown
Sep 01 02:12:25 ofborg-core01 evaluation-filter[3326223]: 2025-09-01T02:12:25.744780Z  INFO ofborg::tasks::evaluationfilter: Not interesting: NixOS/nixpkgs#438399 because of Unknown
Sep 01 02:12:26 ofborg-core01 evaluation-filter[3326223]: 2025-09-01T02:12:26.512588Z  INFO ofborg::tasks::evaluationfilter: Not interesting: NixOS/nixpkgs#438399 because of Unknown
```

@wolfgangwalther I think ofborg is interacting badly with the closing/reopening.
