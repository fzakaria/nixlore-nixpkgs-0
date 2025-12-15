From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pnpm: refactor fetchDeps and configHook to top-level attributes
Date: Mon, 15 Dec 2025 20:10:39 +0000
Message-ID: <469437.c3657395371@nixpkgs.nixlore.dev>
In-Reply-To: <469437@nixpkgs.nixlore.dev>
References: <469437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469437#issuecomment-3657395371
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I rebuild some pnpm deps, no issues :)

packages
- aonsoku.pnpmDeps
- apache-answer.pnpmDeps
- artalk.pnpmDeps
- astro-language-server.pnpmDeps
- atuin-desktop.pnpmDeps
- autobrr.pnpmDeps
- autoprefixer.pnpmDeps
- bash-language-server.pnpmDeps
- bluesky-pds.pnpmDeps
- bumpp.pnpmDeps
- vscode-extensions.eamodio.gitlens.pnpmDeps
- vscode-extensions.kilocode.kilo-code.pnpmDeps
- vscode-extensions.rooveterinaryinc.roo-cline.pnpmDeps
- claude-code-router.pnpmDeps
- e-search.pnpmDeps
- fedistar.pnpmDeps
- homebox.pnpmDeps
- immich.pnpmDeps
- immich-cli.pnpmDeps
- immich-kiosk.pnpmDeps
- moonlight.pnpmDeps
- paperless-ngx.pnpmDeps
- porn-vault.pnpmDeps
- satisfactorymodmanager.pnpmDeps

(some of these didn't expose `pnpmDeps`, I added simple `inherit`s for them)

Can you fix the merge conflict?
