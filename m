From: "sedlund" <sedlund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tailscale: fix tailscale up when using extraSetFlags
Date: Sat, 15 Nov 2025 00:03:43 +0000
Message-ID: <461429.c3535108861@nixpkgs.nixlore.dev>
In-Reply-To: <461429@nixpkgs.nixlore.dev>
References: <461429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461429#issuecomment-3535108861
X-GitHub-Login: sedlund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, good catch.  This has been an existing issue and will require some manual intervention if someone gets theirs into this state.

I did not want to take that on in this cleanup and I feel this change removes most of the pointiness of this edge case of `tailscale down`

`extraUpFlags` has args that are only are valid with `tailscale up`  like `--advertise-tags` and `--client-id`

I think that is another PR
