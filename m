From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-26.05] python3Packages.nltk: 3.9.2 -> 3.9.4
Date: Mon, 29 Jun 2026 21:31:28 +0000
Message-ID: <536474.c4837252052@nixpkgs.nixlore.dev>
In-Reply-To: <536474@nixpkgs.nixlore.dev>
References: <536474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536474#issuecomment-4837252052
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 
`whisperx` isnt failing to build, its a deep dependency, so it can be safely ignored:
```console
┃    │        ┌─ ⚠ python3.14-optuna-4.8.0 failed with exit code 1 after ⏱ 10m55s in pytestCheckPhase
┃    │     ┌─ ⏸ python3.14-pyannote-pipeline-4.0.0
┃    │  ┌─ ⏸ python3.14-pyannote-audio-4.0.4
┃    ├─ ⏸ python3.14-whisperx-3.8.5

76494 Trace/BPT trap: 5          ./bin/kaleido $@
```
