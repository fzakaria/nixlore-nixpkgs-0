From: "erooke" <erooke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/grafana: Drop hardcoded default secret
Date: Tue, 24 Feb 2026 19:10:34 +0000
Message-ID: <484374.c3954183738@nixpkgs.nixlore.dev>
In-Reply-To: <484374@nixpkgs.nixlore.dev>
References: <484374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484374#issuecomment-3954183738
X-GitHub-Login: erooke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Furthermore, it seems there is currently [no way to rotate the secret_key](https://github.com/grafana/grafana/issues/62737#issuecomment-3154444240), which I think is an important thing to mention for existing users of the module.

There is no official way. If anyone else is looking I used this: https://github.com/erooke/grafana-secretkey-rotation-tool to do the rotation with good results.
