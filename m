From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.triton: always support ROCm
Date: Mon, 25 Aug 2025 02:24:30 +0000
Message-ID: <436500.c3218630152@nixpkgs.nixlore.dev>
In-Reply-To: <436500@nixpkgs.nixlore.dev>
References: <436500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436500#issuecomment-3218630152
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seeing a lot of failures in an in-progress review run but it looks like they may be fallout from the recent python libraries bump #431074. Will fix some of the easier failures surfaced by the review run.

- #436656 - python3Packages.llama-index*
- #436666 - python3Packages.albumentations
- #436926 - aider-chat
- #436794 - python3Packages.mlflow
- #436952 - python3Packages.argos-translate-files
- #436968 - python3Packages.asteroid-filterbanks
