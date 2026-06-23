From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] godot_4_7: init at 4.7-stable
Date: Tue, 23 Jun 2026 17:15:58 +0000
Message-ID: <533148.c4781685572@nixpkgs.nixlore.dev>
In-Reply-To: <533148@nixpkgs.nixlore.dev>
References: <533148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533148#issuecomment-4781685572
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [godotengine/godot#120559](https://github.com/godotengine/godot/issues/120559) has been resolved and should be in for the Godot 4.7.1 release. Should we change this PR to account for 4.7.1 or just do that when it's released?

It wouldn't hurt to have a comment in there linking the issue, but I don't think we need to make it conditional since we'll just remove the block for 4.7.1.
