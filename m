From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tesseract: fix passthru override
Date: Sun, 07 Sep 2025 14:47:06 +0000
Message-ID: <440938.c3263825783@nixpkgs.nixlore.dev>
In-Reply-To: <440938@nixpkgs.nixlore.dev>
References: <440938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440938#issuecomment-3263825783
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you see if just removing `loPrio` from the `callPackage` for tesseract4 and 5 fixes this? (This should only be broken atm for those two, 3 should be fine.)
