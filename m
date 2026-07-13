From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] music-assistant: 2.9.6 -> 2.9.8
Date: Mon, 13 Jul 2026 11:53:29 +0000
Message-ID: <541121.c4957647829@nixpkgs.nixlore.dev>
In-Reply-To: <541121@nixpkgs.nixlore.dev>
References: <541121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541121#issuecomment-4957647829
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Trying to test this on my deployment failed with and I am not sure why, yet:

```
> /build/source
> Finished executing pypaBuildPhase
> Running phase: pythonRuntimeDepsCheckHook
> Executing pythonRuntimeDepsCheck
> Checking runtime dependencies for music_assistant-2.9.8-py3-none-any.whl
>   - librosa not installed
For full logs, run:
  nix log /nix/store/qnhjspyip7a6gd61hy025qwv74xx6ycc-music-assistant-2.9.8.drv ===
```

Edit: I could deploy locally and build this branch without this issue, not sure why this only happened in CI ...
