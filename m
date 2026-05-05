From: "Richienb" <Richienb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] playit-agent: init at 0.16.3
Date: Tue, 05 May 2026 15:53:17 +0000
Message-ID: <453451.c4380889443@nixpkgs.nixlore.dev>
In-Reply-To: <453451@nixpkgs.nixlore.dev>
References: <453451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453451#issuecomment-4380889443
X-GitHub-Login: Richienb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should we also alias `playit-cli` as `playit`?

i.e.

```nix
postInstall = ''
	ln -s $out/bin/playit-cli $out/bin/playit
'';
```
