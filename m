From: "britter" <britter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gradle's failure to disable repositories failing to answer can expose builds to malicious artifacts
Date: Mon, 19 Jan 2026 08:17:27 +0000
Message-ID: <481067.c3767024863@nixpkgs.nixlore.dev>
In-Reply-To: <481067@nixpkgs.nixlore.dev>
References: <481067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/481067#issuecomment-3767024863
X-GitHub-Login: britter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The advisory talks about Gradle 8.14.4 being having the fix in the 8.x line, yet there is no such release as of now. I've reached out to the Gradle team to understand when we can expect this release.

Also it doesn't look like they are going to ship a fix for the 7.x line which begs the question whether we should stop supporting that version. This would require reviewing all packages that still build with Gradle 7 and then potentially making upstream fixes to get those projects off Gradle 7.
