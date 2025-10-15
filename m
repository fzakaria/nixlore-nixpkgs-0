From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Reserve a top-level "alt" attrset for overlaying onto
Date: Wed, 15 Oct 2025 18:11:50 +0000
Message-ID: <452282.c3407694221@nixpkgs.nixlore.dev>
In-Reply-To: <452282@nixpkgs.nixlore.dev>
References: <452282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452282#issuecomment-3407694221
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The recommended way of autonomously augmenting Nixpkgs is to apply overlays.

I don't think this is true. I think of overlays as the recommended way of deep-substituting dependencies of things that are already in Nixpkgs, not the way to add new things that aren't in the dependency tree. The only time I've had a desire to overlay new packages into Nixpkgs is when there's an open Nixpkgs PR introducing that package and I don't want to have to migrate more code when it lands. Are there other reasons?
