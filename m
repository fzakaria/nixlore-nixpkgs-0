From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] jetbrains.*-oss: 2025.3.* -> 2026.1.*; migrate build process to bazel_8
Date: Thu, 23 Jul 2026 15:50:35 +0000
Message-ID: <531637.c5060486986@nixpkgs.nixlore.dev>
In-Reply-To: <531637@nixpkgs.nixlore.dev>
References: <531637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531637#issuecomment-5060486986
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There has been a discussion about this PR on Matrix and in the end this is my personal conclusion:

Maintaining this is not possible for me. I barely understand it and I don't have the time, and my use of LLMs here was taken pretty negatively overall.

I will as such resort the plan B, which is to drop the `-oss` IDEs from nixpkgs and remove myself as a maintainer of the JetBrains IDEs and https://github.com/nix-community/nix-jetbrains-plugins, as maintaining an unfree and somewhat malicious stack of software isn't really something I want to do going forward.
