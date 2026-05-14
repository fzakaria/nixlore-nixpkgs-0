From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: discord: cannot use custom updater endpoints
Date: Thu, 14 May 2026 01:03:19 +0000
Message-ID: <519923.c4446426680@nixpkgs.nixlore.dev>
In-Reply-To: <519923@nixpkgs.nixlore.dev>
References: <519923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/519923#issuecomment-4446426680
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fxzzi Nice, glad the custom endpoint path works

The OpenASAR failure is a separate "interaction": `withOpenASAR` replaces Discord’s upstream `resources/app.asar`, so the override no longer has Discord’s `bundle.js` to patch

OpenASAR ships its own updater implementation under `updater/updater.js`/`splash/index.js`
