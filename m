From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openshot-qt: depends on (insecure) "qtwebengine-5.15.19", inhibits upgrade to 25.11
Date: Sun, 30 Nov 2025 22:57:51 +0000
Message-ID: <466670.c3593751555@nixpkgs.nixlore.dev>
In-Reply-To: <466670@nixpkgs.nixlore.dev>
References: <466670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/466670#issuecomment-3593751555
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at the upstream code they still depend on `pyqtwebengine`, so there is no action from the nixpkgs side for this package. If you still want to use this package, follow the directions in the error - just be aware that you may be introducing a security risk in this manner.
