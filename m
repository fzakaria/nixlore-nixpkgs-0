From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Reproducible builds: build date leaks into compressed manpages
Date: Wed, 20 Aug 2025 08:41:52 +0000
Message-ID: <434930.c3204860356@nixpkgs.nixlore.dev>
In-Reply-To: <434930@nixpkgs.nixlore.dev>
References: <434930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/434930#issuecomment-3204860356
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like this was caused by #406922 dropping the `-n` parameter to gzip, testing to make sure, will PR in a bit. /cc @DavHau
