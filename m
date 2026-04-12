From: "boltzmannrain" <boltzmannrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] jetbrains.*-oss: 2025.3 -> 2026.1
Date: Sun, 12 Apr 2026 10:39:26 +0000
Message-ID: <506152.c4231319930@nixpkgs.nixlore.dev>
In-Reply-To: <506152@nixpkgs.nixlore.dev>
References: <506152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506152#issuecomment-4231319930
X-GitHub-Login: boltzmannrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you know how to get the final artifact? I managed to manually build installer and run it, but output looks incomplete
```console
$ SOURCE_DATE_EPOCH=1775948377 bazel run //build:i_build_target -- -Dintellij.build.target.os=linux -Dintellij.build.target.arch=x64
```
some logs in console and files under `out/idea-ce/` but it doesn't match `idea-2026.1.tar.gz ` from https://github.com/JetBrains/intellij-community/releases/tag/idea%2F2026.1 and doesn't seem to have `idea-oss`, `idea`, `idea.sh` or similar executable
