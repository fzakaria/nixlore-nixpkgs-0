From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tracearr: init at 2.5.1
Date: Thu, 05 Feb 2026 00:21:16 +0000
Message-ID: <486972.c3850395545@nixpkgs.nixlore.dev>
In-Reply-To: <486972@nixpkgs.nixlore.dev>
References: <486972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486972#issuecomment-3850395545
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> it seems to hang at the npm prune section of the script.

Yeah you can disable that with `dontNpmPrune = true`
