From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] soundfont-arachno: fix darwin build
Date: Sun, 11 Oct 2026 23:48:12 +0000
Message-ID: <567984.c6115267317@nixpkgs.nixlore.dev>
In-Reply-To: <567984@nixpkgs.nixlore.dev>
References: <567984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567984#issuecomment-6115267317
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW 7z can handle these file names gracefully and could be a good alternative to unzip, but it doesn't define a hook that would handle zip files at the moment ([a patch to do it is here](https://github.com/NixOS/nixpkgs/pull/566897)) so using unzip here is not worse.
