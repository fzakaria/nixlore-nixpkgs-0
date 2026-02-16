From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] meta.problems: Custom package problems [RFC127]
Date: Mon, 16 Feb 2026 21:25:07 +0000
Message-ID: <478539.rc2814084131@nixpkgs.nixlore.dev>
In-Reply-To: <478539.rc2813977483@nixpkgs.nixlore.dev>
References: <478539@nixpkgs.nixlore.dev> <478539.rc2813977483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478539#discussion_r2814084131
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/using/configuration.chapter.md b/doc/using/configuration.chapter.md

@ConnorBaker Right, I see! Then I think it would be best to introduce a separate `assertion` problem kind for generic internal assertions that have been violated, not necessarily relating to broken or unsupported.
