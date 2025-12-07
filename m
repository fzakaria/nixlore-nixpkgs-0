From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: androidenv: composeAndroidPackages fails to build when platformVersions set to latest
Date: Sun, 07 Dec 2025 01:08:21 +0000
Message-ID: <468525.c3621447690@nixpkgs.nixlore.dev>
In-Reply-To: <468525@nixpkgs.nixlore.dev>
References: <468525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/468525#issuecomment-3621447690
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The way to solve this should be via comparing versions-as-strings, rather than assuming versions are integers (which they never are, even if they look like integers).
