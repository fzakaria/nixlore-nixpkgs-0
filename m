From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Merge haskell-updates into staging-next or master
Date: Thu, 28 Aug 2025 07:04:40 +0000
Message-ID: <427145.c3232210292@nixpkgs.nixlore.dev>
In-Reply-To: <427145@nixpkgs.nixlore.dev>
References: <427145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/427145#issuecomment-3232210292
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The concern here is, that once we merge both to master at the same time, the `haskell-updates` stuff basically needs to be rebuilt on master again, correct?

Yes.  And also in a few other situations we incur additional all-haskell rebuild, though maybe not directly on master (typically on `staging-next`) and maybe only part of that would really lead to lost/repeated builds.
