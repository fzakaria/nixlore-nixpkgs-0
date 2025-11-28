From: "m4r1vs" <m4r1vs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: eb-garamond
Date: Fri, 28 Nov 2025 14:50:38 +0000
Message-ID: <465954.c3589608838@nixpkgs.nixlore.dev>
In-Reply-To: <465954@nixpkgs.nixlore.dev>
References: <465954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/465954#issuecomment-3589608838
X-GitHub-Login: m4r1vs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed on darwin by directly adding fontforge to buildInputs and removing python3packages.fontforge

I'll test this on linux and open a PR if it works there too
