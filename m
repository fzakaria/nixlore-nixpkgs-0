From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [Backport release-25.11] librechat: 0.8.0 -> 0.8.4
Date: Tue, 31 Mar 2026 14:20:47 +0000
Message-ID: <505363.c4163016598@nixpkgs.nixlore.dev>
In-Reply-To: <505363@nixpkgs.nixlore.dev>
References: <505363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505363#issuecomment-4163016598
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently failing with:

```
       > Executing npmConfigHook
       > Configuring npm
       > Validating consistency between /nix/var/nix/b/1ymnk9brlv59fkdk7jmz5kbha0/source/package-lock.json and /nix/store/cxnnz6pjw9080pyling4l3zbkhhdcg1v-librechat-0.8.4-npm-deps/package-lock.json
       > Error: EOF while parsing a string at line 1 column 338
```
