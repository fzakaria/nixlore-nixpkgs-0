From: "imnotpoz" <imnotpoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lichii: init at 457
Date: Thu, 03 Dec 2026 23:55:52 +0000
Message-ID: <596440.c7396165672@nixpkgs.nixlore.dev>
In-Reply-To: <596440@nixpkgs.nixlore.dev>
References: <596440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596440#issuecomment-7396165672
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

might also be a good idea to add upstream's .desktop file: https://github.com/zortos293/Lichii/blob/nx2/dist/io.github.zortos293.lichii.desktop

you can do that e.g. in `postInstall` not to mess with cmake's default installPhase with `install -Dm 644 $source $destination`
