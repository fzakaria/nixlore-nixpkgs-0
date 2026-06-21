From: "Yoquec" <Yoquec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] smithy-language-server: init at 0.9.0
Date: Sun, 21 Jun 2026 17:27:57 +0000
Message-ID: <523679.c4762740842@nixpkgs.nixlore.dev>
In-Reply-To: <523679@nixpkgs.nixlore.dev>
References: <523679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523679#issuecomment-4762740842
X-GitHub-Login: Yoquec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know what happened in `3b5e359`, apparently I pushed the entire tree somehow :sweat:. Everything fixed now.

 @SigmaSquadron I changed the derivation to not interpolate `pname`, however I don't know if consumers overriding that will have issues with `lib.getExe`.
 
 Also, the `nixpkgs-vet` is failing now because I set `__structuredAttrs` to `false`. Setting it to true breaks the mitmCache update script. @SigmaSquadron what's the preference here? Having the lint pass or having the update script work?
