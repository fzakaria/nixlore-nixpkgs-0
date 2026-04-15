From: "boltzmannrain" <boltzmannrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] jetbrains.*-oss: 2025.3 -> 2026.1
Date: Wed, 15 Apr 2026 18:18:54 +0000
Message-ID: <506152.c4254427332@nixpkgs.nixlore.dev>
In-Reply-To: <506152@nixpkgs.nixlore.dev>
References: <506152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506152#issuecomment-4254427332
X-GitHub-Login: boltzmannrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ok, got 2026.1 intellij installer building in this branch https://github.com/boltzmannrain/nixpkgs/commits/wip-idea-oss-2026.1-via-bazel/ but repoCache is ~4gb and too big for hydra (fixable if nixified per artifact) and installer will fail on downloads like
```
 * Downloading https://cache-redirector.jetbrains.com/intellij-jbr/jbrsdk-21.0.10-linux-x64-b1163.108.tar.gz
load project (duration=220 ms, end=18:18:10.7312, libraryCount=288, moduleCount=1779, project=/build/source)
```
