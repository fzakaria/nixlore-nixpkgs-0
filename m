From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] luaPackages.lua-resty-http: add lua-resty-string to fix runtime
Date: Wed, 18 Nov 2026 10:50:58 +0000
Message-ID: <589353.r5955122744@nixpkgs.nixlore.dev>
In-Reply-To: <589353@nixpkgs.nixlore.dev>
References: <589353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589353#pullrequestreview-5955122744
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Hmm, there is a `lua-resty-string` rockspec on luarocks.org, but it's outdated: https://luarocks.org/modules/rsander/lua-resty-string/0.09-0

Perhaps we should request deletion and re-upload a new version (maybe via lunarmodules, or ask openresty to publish one?). The rockspec was uploaded 11 years ago and there's a seemingly inactive @rsander GitHub account. I'm not sure if that's the uploader...

This PR LGTM. Waiting for another review before merging.

Reviewed-by: mrcjkb <mrcjkb@users.noreply.github.com>
