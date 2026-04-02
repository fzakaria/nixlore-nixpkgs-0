From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] godot: 4.6.1-stable -> 4.6.2-stable
Date: Thu, 02 Apr 2026 18:55:21 +0000
Message-ID: <506062.c4179858534@nixpkgs.nixlore.dev>
In-Reply-To: <506062@nixpkgs.nixlore.dev>
References: <506062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506062#issuecomment-4179858534
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm trying and failing to replicate the issue you found.

> nix build .#godot_4_6-mono.passthru.export-template
> nix build .#godot_4_6-mono.passthru.export-templates-bin

Is this the same reference? Both builds here:

https://github.com/user-attachments/assets/572e8860-f6de-4282-ab47-dc6d74b09e6b

> Did the update script complete?

I did try to use the update script but it did not work fully. So I did a manual hacky `deps.json` update. Which yielded no changes in `deps.json`, and it generated an equal file to the one that existed previously.
