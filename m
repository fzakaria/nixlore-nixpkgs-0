From: "boltzmannrain" <boltzmannrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] jetbrains.*-oss: 2025.3 -> 2026.1
Date: Mon, 13 Apr 2026 22:01:18 +0000
Message-ID: <506152.c4239907060@nixpkgs.nixlore.dev>
In-Reply-To: <506152@nixpkgs.nixlore.dev>
References: <506152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506152#issuecomment-4239907060
X-GitHub-Login: boltzmannrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's progress so far https://github.com/boltzmannrain/nixpkgs/commit/7ec1a7673897dc9639a09b0132cae29d5d88fb8c - isolated and no bazel patching, it was getting quite far for master intellij-community, but I was trying to extend it to work with 2026.1 and still getting assorted errors (some of commented lines in diff are attempts to fix). Not sure if I'll have time to get more progress, but maybe combined with your patches it may work (and then we can look into doing required tweaks to bazel_{8,9}/build-support)
