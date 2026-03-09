From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix_required_mounts.py::symlink_parents returns non-existent paths
Date: Mon, 09 Mar 2026 05:57:03 +0000
Message-ID: <497824.c4021344644@nixpkgs.nixlore.dev>
In-Reply-To: <497824@nixpkgs.nixlore.dev>
References: <497824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/497824#issuecomment-4021344644
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jfly oof, shame on me; Just glancing over, but I think this is meant to recursively resolve a symlink, and return a trace of all intermediate symlinks. Not sure why I'm checking for `is_relative_to` instead of `!is_absolute`. "Parent" as equivalent/dual to "target", probably better renamed
