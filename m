From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: add rfc42 settings option
Date: Wed, 15 Oct 2025 23:34:00 +0000
Message-ID: <444920.c3408636926@nixpkgs.nixlore.dev>
In-Reply-To: <444920@nixpkgs.nixlore.dev>
References: <444920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444920#issuecomment-3408636926
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you even express the nginx config format in rfc42 style options?

The format is highly ordering dependent and allows repeating of some options, but not all. The semantics of some options is totally different to others. We need merging at multiple levels like servers, virtualhosts, locations and probably some more but also allow overrides there.

Do you have some examples for the setting and what it produces?
