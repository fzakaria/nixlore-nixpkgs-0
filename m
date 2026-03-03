From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terminusdb: 12.0.2 -> 12.0.4
Date: Tue, 03 Mar 2026 18:29:58 +0000
Message-ID: <489365.rc2879876050@nixpkgs.nixlore.dev>
In-Reply-To: <489365.patch.76453944117e@nixpkgs.nixlore.dev>
References: <489365@nixpkgs.nixlore.dev> <489365.patch.76453944117e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489365#discussion_r2879876050
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/terminusdb/tests.nix b/pkgs/by-name/te/terminusdb/tests.nix
> @@ -22,15 +22,6 @@ buildNpmPackage {
>    npmDepsHash = "sha256-vNafxS19++AszhcYTw1jnfI4HMUyy5lOgKvjHHcGpWg=";

I get a hash mismatch in tests, have you forgotten to update it?
```suggestion
  npmDepsHash = "sha256-R2kbwHhlja5mH2AGpyiiVCz3YmSWF9cWptOTdcZb0PM=";
```
