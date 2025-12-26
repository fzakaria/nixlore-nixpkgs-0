From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thinkpad-scripts: migrate to by-name, modernize
Date: Fri, 26 Dec 2025 18:08:54 +0000
Message-ID: <474355.c3693190170@nixpkgs.nixlore.dev>
In-Reply-To: <474355@nixpkgs.nixlore.dev>
References: <474355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474355#issuecomment-3693190170
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah it is. They're relying on old functionality of the package setuptools. Eventually, if these packages don't migrate or replacement libraries are created, the packages that rely on pkg_resources may have to be dropped
