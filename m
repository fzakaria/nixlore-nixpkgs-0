From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] jetbrains.*-oss: 2025.3 -> 2026.1
Date: Fri, 03 Apr 2026 17:02:14 +0000
Message-ID: <506152.c4184279324@nixpkgs.nixlore.dev>
In-Reply-To: <506152@nixpkgs.nixlore.dev>
References: <506152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506152#issuecomment-4184279324
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

JetBrains "switched"* to Bazel for building. I haven't looked into the details, but we probably need to do some major reworks to have it build with jps-bootstrap, as that is probably just not tested anymore by JetBrains.

\*: They used Bazel before, but the OSS builds were still using their jps-bootstrap based tooling.
