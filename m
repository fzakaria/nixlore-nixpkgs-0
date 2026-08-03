From: "kilianar" <kilianar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vscode: files duplicated between `node_modules` and `node_modules.asar.unpacked`
Date: Mon, 03 Aug 2026 09:03:57 +0000
Message-ID: <547856.c5164358881@nixpkgs.nixlore.dev>
In-Reply-To: <547856@nixpkgs.nixlore.dev>
References: <547856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/547856#issuecomment-5164358881
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I’m fairly sure. As shown in your screenshots, directories under `node_modules.asar.unpacked` also appear under `node_modules`, e.g. `vscode-oniguruma` and `windows-foreground-love`
