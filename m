From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpclient: 2.5.0 -> 2.5.1
Date: Sun, 28 Dec 2025 20:16:10 +0000
Message-ID: <474853.c3695018867@nixpkgs.nixlore.dev>
In-Reply-To: <474853@nixpkgs.nixlore.dev>
References: <474853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474853#issuecomment-3695018867
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This will need some adjustment to install the new hipreport.sh script and testing to make sure the new functionality works. (The script is hardcoding `/opt/homebrew/bin/gpclient` so it may also need some patching.)

https://github.com/yuezk/GlobalProtect-openconnect/commit/7d87442f73fdc0b252cffd8234a8328d29299c75
