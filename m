From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wqy_zenhei: use installFonts
Date: Sun, 31 May 2026 17:53:11 +0000
Message-ID: <523776.c4587561233@nixpkgs.nixlore.dev>
In-Reply-To: <523776@nixpkgs.nixlore.dev>
References: <523776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523776#issuecomment-4587561233
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is this correct?
```nix
installPhase = '' 
     runHook preInstall 
     runHook postInstall 
'';
```
