From: "boltzmannrain" <boltzmannrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] jetbrains.*-oss: 2025.3 -> 2026.1
Date: Tue, 14 Apr 2026 17:43:34 +0000
Message-ID: <506152.c4245971078@nixpkgs.nixlore.dev>
In-Reply-To: <506152@nixpkgs.nixlore.dev>
References: <506152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506152#issuecomment-4245971078
X-GitHub-Login: boltzmannrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

a little closer with https://github.com/NixOS/nixpkgs/commit/ae8661880696974eec56fa1d95ec4000ecac5b42 now need to patch nested bazel call to have appropriate args to a given stage (currently I added patch to add commandArgs, but this doesn't cover `registry`, `repo_cache` and `vendor_dir` where appropriate)
