From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-task: 3.53.1 -> 3.55.0
Date: Thu, 22 Oct 2026 20:08:42 +0000
Message-ID: <571117.r5620201812@nixpkgs.nixlore.dev>
In-Reply-To: <571117@nixpkgs.nixlore.dev>
References: <571117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571117#pullrequestreview-5620201812
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The bump itself looks good.  go-task and its Go dependents build on all platforms.  The aarch64-darwin failures are in stirling-pdf and stirling-pdf-desktop, which can't find the `org.gradle.toolchains.foojay-resolver-convention` plugin in their offline Gradle cache.  That is caused by those packages, not by this bump, and they already failed on hosted Darwin runners in #568090.

Reviewed-by: yzhou216 <yzhou216@users.noreply.github.com>
