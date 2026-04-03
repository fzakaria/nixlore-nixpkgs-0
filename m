From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefly-iii: 6.4.22 -> 6.5.9
Date: Fri, 03 Apr 2026 21:52:41 +0000
Message-ID: <496916.r4057445216@nixpkgs.nixlore.dev>
In-Reply-To: <496916@nixpkgs.nixlore.dev>
References: <496916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496916#pullrequestreview-4057445216
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Using `let in` is definitely better for this use-case. The package builds and runs fine. I can't seem to find any breaking changes in the changelogs so backporting this should be fine.

Reviewed-by: Hythera <Hythera@users.noreply.github.com>
