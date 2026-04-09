From: "boltzmannrain" <boltzmannrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] jetbrains.*-oss: 2025.3 -> 2026.1
Date: Thu, 09 Apr 2026 15:45:20 +0000
Message-ID: <506152.c4215548803@nixpkgs.nixlore.dev>
In-Reply-To: <506152@nixpkgs.nixlore.dev>
References: <506152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506152#issuecomment-4215548803
X-GitHub-Login: boltzmannrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sounds odd yeah, do you have current state in a branch somewhere? Can try to debug too when I have time
Maybe the issue is that nested bazel is called from build action in which case it might be sandboxed and not allowed to write outside. `--spawn_strategy=standalone` might help in that case
