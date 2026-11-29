From: "joaosreis" <joaosreis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: zotero
Date: Sun, 29 Nov 2026 16:00:45 +0000
Message-ID: <595059.c7258545100@nixpkgs.nixlore.dev>
In-Reply-To: <595059@nixpkgs.nixlore.dev>
References: <595059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/595059#issuecomment-7258545100
X-GitHub-Login: joaosreis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's not a build issue per se, but rather that your system refuses to build the package due to the reasons described in the logs. This is, it depends on `firefox-esr-140-bin-unwrapped-140.17.0esr` which has reached EOL and marked as insecure, so you need to manually permit this package in your system configuration if you wish.
