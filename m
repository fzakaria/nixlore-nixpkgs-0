From: "lelgenio" <lelgenio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: material-maker: Segfault On Launch
Date: Tue, 10 Nov 2026 03:33:46 +0000
Message-ID: <583880.c6758210715@nixpkgs.nixlore.dev>
In-Reply-To: <583880@nixpkgs.nixlore.dev>
References: <583880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/583880#issuecomment-6758210715
X-GitHub-Login: lelgenio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is due to a bug in patchelf, the update is set to be reverted in staging
