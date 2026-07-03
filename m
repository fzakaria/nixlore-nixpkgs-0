From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pnpm_10_29_2: mark insecure
Date: Fri, 03 Jul 2026 08:54:55 +0000
Message-ID: <535889.c4874508954@nixpkgs.nixlore.dev>
In-Reply-To: <535889@nixpkgs.nixlore.dev>
References: <535889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535889#issuecomment-4874508954
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jaredmontoya thanks for letting us know which packages are important to you :)

`tailwindcss-language-server` is fixed and it has reached 26.11, updating your nixpkgs will fix the insecurity warning: https://nixpk.gs/pr-tracker.html?pr=536291

The rest of the packages you mentioned were not affected by this breakage, they are on `pnpm_10` (that is not marked is insecure) and not `pnpm_10_29_2`:
- `bash-language-server`
- `svelte-language-server`
- `session-desktop`
