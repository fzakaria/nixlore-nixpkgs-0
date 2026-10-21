From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] beamPackages: inject cacert trust stores for deps that bundle root CA stores
Date: Wed, 21 Oct 2026 12:53:51 +0000
Message-ID: <576652.c6316502691@nixpkgs.nixlore.dev>
In-Reply-To: <576652@nixpkgs.nixlore.dev>
References: <576652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576652#issuecomment-6316502691
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Great! This means it doesn't fix the eMudhra issues in e.g. Mobilizon and Pleroma yet, though, I'll file a separate PR for these two applications.

Do they have separate CA stores besides the ones this PR injects through buildMix?
