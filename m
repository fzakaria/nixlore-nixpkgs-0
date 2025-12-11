From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor architecture
Date: Thu, 11 Dec 2025 14:14:41 +0000
Message-ID: <446307.c3642130758@nixpkgs.nixlore.dev>
In-Reply-To: <446307@nixpkgs.nixlore.dev>
References: <446307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446307#issuecomment-3642130758
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NixOS/nix-formatting 
I'm getting the following error message if I do `nix fmt`:
```
error:
       … while evaluating an expression to select 'drvPath' on it
         at «internal»:1:552:
       … while evaluating strict
         at «internal»:1:552:
       (stack trace truncated; use '--show-trace' to show the full trace)

       error: hash mismatch in file downloaded from 'https://biomejs.dev/schemas/2.1.2/schema.json':
         specified: sha256-Qqd0XcWs54rigdyGXFysif32MBzbomWI0jkpSUeZFB8=
         got:       sha256-n4Y16J7g34e0VdQzRItu/P7n5oppkY4Vm4P1pQxOILU=
```
If I try to rebase with `git rebase upstream/master` then I'm getting a ton of merge conflicts. Any suggestions what I should do?
