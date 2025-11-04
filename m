From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-commander: 8.0.4 -> 8.0.5
Date: Tue, 04 Nov 2025 13:55:11 +0000
Message-ID: <456317.c3486126388@nixpkgs.nixlore.dev>
In-Reply-To: <456317@nixpkgs.nixlore.dev>
References: <456317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456317#issuecomment-3486126388
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't figure out the right invocation of `nixpkgs-review` to get it to build `matrix-commander`

```
$ nixpkgs-review pr --systems all --print-result 456317 -p matrix-commander --eval local --extra-nixpkgs-config '{ permittedInsecurePackages = [ "olm-2.3.16" ]; }'
```

cc @Mic92
