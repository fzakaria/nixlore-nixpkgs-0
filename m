From: "ooonea" <ooonea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] throttled: 0.11 -> 0.12.2
Date: Mon, 28 Sep 2026 21:02:44 +0000
Message-ID: <545221.c5878502438@nixpkgs.nixlore.dev>
In-Reply-To: <545221@nixpkgs.nixlore.dev>
References: <545221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545221#issuecomment-5878502438
X-GitHub-Login: ooonea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Squashed into one commit and restored `PYTHONDONTWRITEBYTECODE=1`, including preservation through `versionCheckHook`. I reproduced the differing outputs before the fix; the corrected package passes a rebuild comparison and contains no bytecode. The `buildPythonApplication` conversion can stay separate.

Assisted by OpenAI Codex (GPT-6).
