From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llama-swap: 182 -> 183
Date: Thu, 15 Jan 2026 19:35:12 +0000
Message-ID: <480125.c3756540873@nixpkgs.nixlore.dev>
In-Reply-To: <480125@nixpkgs.nixlore.dev>
References: <480125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480125#issuecomment-3756540873
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the full nixpkgs-review !

The build failure on x64_64-darwin was already present in the [previous update](https://github.com/NixOS/nixpkgs/pull/477972).

It looks like a failing test, should I skip it on that architecture or do you know of a way to make it pass ?
