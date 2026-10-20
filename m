From: "Infinidoge" <Infinidoge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjdk: generate cacerts from cacert for JDK 11+
Date: Tue, 20 Oct 2026 23:05:19 +0000
Message-ID: <576518.r5592890167@nixpkgs.nixlore.dev>
In-Reply-To: <576518@nixpkgs.nixlore.dev>
References: <576518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576518#pullrequestreview-5592890167
X-GitHub-Login: Infinidoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This feels like something that should have a build option, instead of being something we do unilaterally. However, considering that Java 8 doesn't have a build option to toggle it, this is fine as is.

Reviewed-by: Infinidoge <Infinidoge@users.noreply.github.com>
