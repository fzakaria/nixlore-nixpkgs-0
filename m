From: "thomas-zahner" <thomas-zahner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lychee: 0.22.0 -> 0.23.0
Date: Wed, 04 Mar 2026 10:54:32 +0000
Message-ID: <490484.c3996763384@nixpkgs.nixlore.dev>
In-Reply-To: <490484@nixpkgs.nixlore.dev>
References: <490484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490484#issuecomment-3996763384
X-GitHub-Login: thomas-zahner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Scrumplex Thank you for the patch, this seems to work!

> Edit: I don't think cacert needs to be present at runtime, as we can reasonably expect downstream users to have impure ca-certificates either on NixOS or other distros. The only edge case is usage of lychee within Nix builds, where cacert is explictly needed.

Do you mean I should specify `cacert` in `nativeBuildInputs` instead?
