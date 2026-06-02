From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] electron.wrapElectronHook: init
Date: Tue, 02 Jun 2026 16:34:03 +0000
Message-ID: <487711.c4604539786@nixpkgs.nixlore.dev>
In-Reply-To: <487711@nixpkgs.nixlore.dev>
References: <487711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487711#issuecomment-4604539786
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let's just say for now that we don't wanna override `process.argv`.
Still, there were some interesting lessons from the shim experiments.
E.g. the fact that you can override `process.resourcesPath`, which removes the need to patch every occurrence.

I still have some ideas to try out but I don't expect much from them.
