From: "tree-sapii" <tree-sapii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailwindcss-language-server: 0.14.28 -> 0.14.29
Date: Sat, 13 Jun 2026 03:18:03 +0000
Message-ID: <531212.c4697295487@nixpkgs.nixlore.dev>
In-Reply-To: <531212@nixpkgs.nixlore.dev>
References: <531212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531212#issuecomment-4697295487
X-GitHub-Login: tree-sapii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It builds on my system but i am not sure why nixpkgs review doesnt
```
tailwindcss-language-server> /nix/store/s8fcghgy3h0h9b0z2911hd13dpwbwd55-tailwindcss-language-server-0.14.29/lib/tailwindcss-language-server/packages/tailwindcss-language-service/node_modules/.bin/vitest: interpreter directive changed from "#!/bin/sh" to "/nix/store/gik3rh1vz2jlgnifb9dh6vc6sxwwz9jj-bash-5.3p9/bin/sh"
tailwindcss-language-server> /nix/store/s8fcghgy3h0h9b0z2911hd13dpwbwd55-tailwindcss-language-server-0.14.29/lib/tailwindcss-language-server/packages/tailwindcss-language-service/node_modules/.bin/semver: interpreter directive changed from "#!/bin/sh" to "/nix/store/gik3rh1vz2jlgnifb9dh6vc6sxwwz9jj-bash-5.3p9/bin/sh"
tailwindcss-language-server> /nix/store/s8fcghgy3h0h9b0z2911hd13dpwbwd55-tailwindcss-language-server-0.14.29/lib/tailwindcss-language-server/packages/tailwindcss-language-service/node_modules/.bin/installServerIntoExtension: interpreter directive changed from "#!/bin/sh" to "/nix/store/gik3rh1vz2jlgnifb9dh6vc6sxwwz9jj-bash-5.3p9/bin/sh"
tailwindcss-language-server> /nix/store/s8fcghgy3h0h9b0z2911hd13dpwbwd55-tailwindcss-language-server-0.14.29/lib/tailwindcss-language-server/packages/tailwindcss-language-service/node_modules/.bin/tsc: interpreter directive changed from "#!/bin/sh" to "/nix/store/gik3rh1vz2jlgnifb9dh6vc6sxwwz9jj-bash-5.3p9/bin/sh"
tailwindcss-language-server> stripping (with command strip and flags -S -p) in  /nix/store/s8fcghgy3h0h9b0z2911hd13dpwbwd55-tailwindcss-language-server-0.14.29/lib /nix/store/s8fcghgy3h0h9b0z2911hd13dpwbwd55-tailwindcss-language-server-0.14.29/bin
tailwindcss-language-server> making symlink relative: /nix/store/s8fcghgy3h0h9b0z2911hd13dpwbwd55-tailwindcss-language-server-0.14.29/bin/tailwindcss-language-server
┏━ Dependency Graph:
┃ ✔ tailwindcss-language-server-0.14.29 ⏱ 33s
┣━━━ Builds
┗━ ∑ ⏵ 0 │ ✔ 1 │ ⏸ 0 │ Finished at 23:15:40 after 44s
```
