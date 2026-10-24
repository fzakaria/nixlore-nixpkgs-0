From: "britter" <britter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gradle: 8.14.4 -> 8.14.6, 9.8.0 -> 9.8.2
Date: Sat, 24 Oct 2026 11:28:15 +0000
Message-ID: <577697.c6383651882@nixpkgs.nixlore.dev>
In-Reply-To: <577697@nixpkgs.nixlore.dev>
References: <577697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577697#issuecomment-6383651882
X-GitHub-Login: britter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are lots of package builds, and it's hard to tell which of these are really packages using Gradle to build. I think I'm going to try to compose a list of packages the build with Gradle and then try again. I don't think a minor version bump would cause a package to break that isn't build with Gradle and only uses it as a transitive dependency somehow.
