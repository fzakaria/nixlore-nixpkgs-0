From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kodiPackages.sendtokodi: Add deno to PATH for YouTube JS challenges
Date: Sat, 29 Nov 2025 23:24:54 +0000
Message-ID: <466006.c3592020101@nixpkgs.nixlore.dev>
In-Reply-To: <466006@nixpkgs.nixlore.dev>
References: <466006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/466006#issuecomment-3592020101
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse you have to enable debug logging (unsure if really needed) and component-specific logging for add-ons. Then in the kodi log you should see lines produced by yt-dlp.

This way, I was just able to confirm that https://github.com/NixOS/nixpkgs/pull/466381 leads to
```
debug <general>: [youtube] [jsc:deno] Solving JS challenges using deno
```
Quick reminder that https://github.com/NixOS/nixpkgs/pull/466381 (the potentially better approach) shifts the maintenance burden to yt-dlp maintainers.
