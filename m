From: "boltzmannrain" <boltzmannrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] jetbrains.*-oss: 2025.3 -> 2026.1
Date: Thu, 09 Apr 2026 18:27:56 +0000
Message-ID: <506152.c4216525348@nixpkgs.nixlore.dev>
In-Reply-To: <506152@nixpkgs.nixlore.dev>
References: <506152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506152#issuecomment-4216525348
X-GitHub-Login: boltzmannrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For big projects you may also hit hydra artifact size limit (4gb?) like envoy currently does, maybe switching to nixified repo cache can help with that, but didn't have time to make a decently working prototype yet. Plus there's indeed a need to work on moving build support to top-level (or at least expose via `bazel_8.buildBazelPackage`)
