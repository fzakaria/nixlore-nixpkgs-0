From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] top-level/stage: abort lazily in internallyDisallowedAttrPathsOverlay
Date: Wed, 02 Sep 2026 17:31:47 +0000
Message-ID: <537799.c5513677544@nixpkgs.nixlore.dev>
In-Reply-To: <537799@nixpkgs.nixlore.dev>
References: <537799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537799#issuecomment-5513677544
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for missing this.

I'm fine to merge this. To be honest, I disagree with the design behind meta.problems only being allowed for leaf packages - @whispersofthedawn has convinced me that it should be allowed everywhere. But this is a fine incremental improvement.
