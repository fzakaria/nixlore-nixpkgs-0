From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] jetbrains.*-oss: 2025.3.* -> 2026.1.*; migrate build process to bazel_8
Date: Wed, 05 Aug 2026 15:40:29 +0000
Message-ID: <531637.c5193923071@nixpkgs.nixlore.dev>
In-Reply-To: <531637@nixpkgs.nixlore.dev>
References: <531637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531637#issuecomment-5193923071
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rubenhoenle 
The malicious here was mostly in regards to how JetBrains treats the open source part of their software stack, and honestly was mostly phrasing I used out of frustration. They are probably not actively malicious, bust most certainly don't really seem to care.

I tried reaching out to JetBrains about the state of the OSS intellij-community stack multiple times over various channels, and nobody ever got back to me.

The entire Bazel build process (or build process in general) is undocumented with the assumed idea that providing artifacts via GitHub Actions is enough.

This is not an open source project, it's a source available project, JetBrains does not seem to care of actually running any sort of OSS project here.

They have broken parts of the build process mid patch release this cycle by just switching to a completely different way JCEF is bundled in the IDE, without any public announcement or even entry in the changelog, hidden behind issue numbers that aren't public on their tracker (https://github.com/NixOS/nixpkgs/pull/546636#issuecomment-5106020550)

I hope this explains my frustration.
