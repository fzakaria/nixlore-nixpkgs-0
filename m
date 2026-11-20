From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zstd: add meta.identifiers.cpeParts
Date: Fri, 20 Nov 2026 16:29:21 +0000
Message-ID: <590900.r5995978852@nixpkgs.nixlore.dev>
In-Reply-To: <590900@nixpkgs.nixlore.dev>
References: <590900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590900#pullrequestreview-5995978852
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM!
```
nix-instantiate --eval -A zstd.meta.identifiers.cpe
"cpe:2.3:a:facebook:zstandard:1.5.7:*:*:*:*:*:*:*"
```

Reviewed-by: iedame <iedame@users.noreply.github.com>
