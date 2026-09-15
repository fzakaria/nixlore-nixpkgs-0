From: "preprocessor" <preprocessor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dejavu-fonts: use installFonts
Date: Tue, 15 Sep 2026 16:44:43 +0000
Message-ID: <562727.c5684255571@nixpkgs.nixlore.dev>
In-Reply-To: <562727@nixpkgs.nixlore.dev>
References: <562727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562727#issuecomment-5684255571
X-GitHub-Login: preprocessor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> normally you'd want `preInstall` and `postInstall`, did you omit `postInstall` for a certain reason?

Only because the original code didn't have it. I don't mind to add it to meet standard conventions.
