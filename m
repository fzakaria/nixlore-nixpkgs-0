From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/swanctl: fix the cert and cacert options
Date: Fri, 06 Mar 2026 22:04:11 +0000
Message-ID: <496812.r3906265012@nixpkgs.nixlore.dev>
In-Reply-To: <496812@nixpkgs.nixlore.dev>
References: <496812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496812#pullrequestreview-3906265012
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are `connections.<conn>.local<suffix>.certs` and `
connections.<conn>.local<suffix>.cert<suffix>`, maybe you confused these two?
