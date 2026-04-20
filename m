From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ivpn: enable __structuredAttrs
Date: Mon, 20 Apr 2026 09:46:42 +0000
Message-ID: <511561.c4279532092@nixpkgs.nixlore.dev>
In-Reply-To: <511561@nixpkgs.nixlore.dev>
References: <511561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511561#issuecomment-4279532092
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`strictDeps` is already set by `buildGoModule`, thus making it redundant to set it explicitly, so I dropped it. Build unaffected
