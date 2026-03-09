From: "chillcicada" <chillcicada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sparkle: 1.26.2 -> pre-release
Date: Mon, 09 Mar 2026 01:57:14 +0000
Message-ID: <498083.r3912468168@nixpkgs.nixlore.dev>
In-Reply-To: <498083@nixpkgs.nixlore.dev>
References: <498083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498083#pullrequestreview-3912468168
X-GitHub-Login: chillcicada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Is this the expected behavior of nix-update?

- version from `https://api.github.com/repos/xishang0128/sparkle/releases/latest`: 1.26.0

```sh
curl -sL https://api.github.com/repos/xishang0128/sparkle/releases/latest | jq -r .tag_name
```

- version from the first of `https://api.github.com/repos/xishang0128/sparkle/releases` or `https://github.com/xishang0128/sparkle/releases.atom`: pre-release

```sh
curl -sL https://api.github.com/repos/xishang0128/sparkle/releases | jq 'first' | jq -r .tag_name
```
