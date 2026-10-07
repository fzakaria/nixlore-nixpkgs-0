From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Immich: Authenticated SVG upload reaches ImageMagick coders and enables RCE
Date: Wed, 07 Oct 2026 08:52:16 +0000
Message-ID: <570883.c6034444749@nixpkgs.nixlore.dev>
In-Reply-To: <570883@nixpkgs.nixlore.dev>
References: <570883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/570883#issuecomment-6034444749
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This vulnerability does not impact us (directly?) because it is related to the Docker configuration. I tracked down the actual fix to https://github.com/immich-app/base-images/commit/e6d98454d6e6ed9a24df4ceff048590fbca30cd0 (full docker changes between v3.2.2 and v3.2.4: https://github.com/immich-app/base-images/compare/202608300913...202609281550)

I'm not sure if we need to do the same changes regarding imagemagick in nixpkgs or if we are already handling that. If we are not, then this also affects unstable.
