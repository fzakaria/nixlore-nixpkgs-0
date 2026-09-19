From: "suorcd" <suorcd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] angie: 1.12.1 -> 1.12.2
Date: Sat, 19 Sep 2026 21:55:48 +0000
Message-ID: <565051.c5745583708@nixpkgs.nixlore.dev>
In-Reply-To: <565051@nixpkgs.nixlore.dev>
References: <565051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565051#issuecomment-5745583708
X-GitHub-Login: suorcd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pbsds thanks for landing #564668. This backport is green and mergeable; could you take it? 26.05 also still needs #556784 (drops the stale knownVulnerabilities marker) for angie to stop being marked insecure, and the two do not conflict.
