From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] open-webui: fix build
Date: Tue, 02 Sep 2025 03:37:26 +0000
Message-ID: <438551.c3243676352@nixpkgs.nixlore.dev>
In-Reply-To: <438551@nixpkgs.nixlore.dev>
References: <438551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438551#issuecomment-3243676352
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think what I would prefer is to rename the current rapidocr-onnxruntime package to rapidocr and then restore the 1.x package as rapidocr-onnxruntime — then when no package depends on the 1.x API anymore we can safely remove the old version once more
