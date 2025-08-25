From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] npins: remove explicit dependency on nix
Date: Mon, 25 Aug 2025 08:45:01 +0000
Message-ID: <436447.c3219370186@nixpkgs.nixlore.dev>
In-Reply-To: <436447@nixpkgs.nixlore.dev>
References: <436447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436447#issuecomment-3219370186
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is a valid discussion to have, however for npins it seems to be the correct decision (I had asked @raitobezarius in private for a second opinion before merging), so I suggest moving this into a dedicated issue.

> Some of these may be actual requirements on the reference nix implementation, due to differences in the features, API, or command output, so it's not like they can all be removed.

Even if npins depended on a specific Nix implementation, then taking in `nix` as an input would not be sufficient anyways, so removing the explicit input changes nothing about that. Currently, we have no contract binding the `nix` attribute to make any guarantees about features or implementation.
