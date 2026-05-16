From: "Notarin" <Notarin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Update Request: moxnotify
Date: Sat, 16 May 2026 04:36:10 +0000
Message-ID: <518365.c4465601822@nixpkgs.nixlore.dev>
In-Reply-To: <518365@nixpkgs.nixlore.dev>
References: <518365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/518365#issuecomment-4465601822
X-GitHub-Login: Notarin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The version in the derivation is currently `0.1.0`, indicating we're updating it by tag/release, but reviewing the repo they dont actually increment their version, so the derivation will need to be switched to version by version+unstable+date instead
