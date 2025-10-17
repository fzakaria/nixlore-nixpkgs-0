From: "charludo" <charludo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pinchflat: make TZ variable optional
Date: Fri, 17 Oct 2025 11:39:44 +0000
Message-ID: <452647.c3415151911@nixpkgs.nixlore.dev>
In-Reply-To: <452647@nixpkgs.nixlore.dev>
References: <452647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452647#issuecomment-3415151911
X-GitHub-Login: charludo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Based on my testing it seams like pinchflat would default to UTC if `TZ` is not set.

Yes exactly, so I'd [refer if we didn't have to hard-code the default in here as well, and instead let pinchflat take care of choosing the default itself.
