From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atuin-desktop: 0.2.5 -> 0.2.11
Date: Thu, 18 Dec 2025 06:27:29 +0000
Message-ID: <471733.c3668602043@nixpkgs.nixlore.dev>
In-Reply-To: <471733@nixpkgs.nixlore.dev>
References: <471733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471733#issuecomment-3668602043
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Currently this package is failing on master:
> 
> How is it on 25.11? Feel free to add the backport label if necessary.

Since Atuin-desktop is a very early Beta, we are backporting all releases simply because many important fixes are always introduced, as well as the underlying data format is being modified, which would result in synchronisation failures with the sync server. Hope everything will work on the release branch as well.
