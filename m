From: "AiyionPrime" <AiyionPrime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: uradvd: wrong pname is exported in packages.json.br
Date: Sat, 10 Jan 2026 15:54:07 +0000
Message-ID: <446641.c3733072170@nixpkgs.nixlore.dev>
In-Reply-To: <446641@nixpkgs.nixlore.dev>
References: <446641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/446641#issuecomment-3733072170
X-GitHub-Login: AiyionPrime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice, `nixos-unstable-small` already reports the correct pname.

```bash
curl -Ls https://channels.nixos.org/nixos-unstable-small/packages.json.br | brotli -d | jq | grep 'pname.*uradvd'
```

```console
      "pname": "uradvd",
```

I assume it's only a matter of hours until the same goes for
`nixos-unstable` and the channel `nixos-25.11`?
Or would the latter require a backport?
