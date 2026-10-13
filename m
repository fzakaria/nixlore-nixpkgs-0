From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/containers: apply localMacAddress to extra veths
Date: Tue, 13 Oct 2026 06:45:07 +0000
Message-ID: <560661.r5499747863@nixpkgs.nixlore.dev>
In-Reply-To: <560661@nixpkgs.nixlore.dev>
References: <560661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560661#pullrequestreview-5499747863
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested in a VM with my config, LGTM! For clarity, because I didn't pick up on this at first read, this only applies to MAC addresses specified for individual `extraVeths`. Without the patch it indeed doesn't use the specified one, and with the patch it properly does.

I idly wonder whether the `extraVeths` MACs should default to the container-wide one, which was the behavior I expected before checking, but that's definitely not a concern for this PR.

Good work and welcome to Nixpkgs! :)

Reviewed-by: GraysonTinker <GraysonTinker@users.noreply.github.com>
