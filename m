From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/tpm2: create tss user and group if either is required
Date: Wed, 18 Feb 2026 10:56:40 +0000
Message-ID: <490284.r3819189673@nixpkgs.nixlore.dev>
In-Reply-To: <490284@nixpkgs.nixlore.dev>
References: <490284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490284#pullrequestreview-3819189673
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I think allowing configuration of the user and group is a mistake specifically for this reason.  We should just hardcode the tss user and group. But that's maybe a different discussion.

Reviewed-by: arianvp <arianvp@users.noreply.github.com>
