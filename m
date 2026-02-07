From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SiYuan has Arbitrary File Write via /api/file/copyFile leading to RCE
Date: Sat, 07 Feb 2026 02:19:29 +0000
Message-ID: <487280.c3863362393@nixpkgs.nixlore.dev>
In-Reply-To: <487280@nixpkgs.nixlore.dev>
References: <487280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/487280#issuecomment-3863362393
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think we're impacted by these recent siyuan CVEs very much: nixpkgs only packages the standalone siyuan desktop app, that's used locally only.
Nixpkgs/NixOS doesn't provide an easy way to set up a server IIRC.
