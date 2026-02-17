From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/weblate: fix NixOS test
Date: Tue, 17 Feb 2026 15:47:09 +0000
Message-ID: <491275.c3915481966@nixpkgs.nixlore.dev>
In-Reply-To: <491275@nixpkgs.nixlore.dev>
References: <491275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491275#issuecomment-3915481966
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The nixos test complains about how the key setting:

```
client # Error: Using 'key' in settings is insecure, use [keys] section instead.
