From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ibis-framework: fix changelog
Date: Wed, 29 Apr 2026 22:47:59 +0000
Message-ID: <514807.c4348078917@nixpkgs.nixlore.dev>
In-Reply-To: <514807@nixpkgs.nixlore.dev>
References: <514807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514807#issuecomment-4348078917
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> doesn't work https://github.com/ibis-project/ibis/blob/12.0.0/docs/release_notes.md

@pbsds That's the old changelog URL^. This changes it to `https://github.com/ibis-project/ibis/releases/tag/${finalAttrs.src.tag}` which does work.
