From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: wget on zfs
Date: Tue, 30 Jun 2026 15:21:40 +0000
Message-ID: <488504.c4845159929@nixpkgs.nixlore.dev>
In-Reply-To: <488504@nixpkgs.nixlore.dev>
References: <488504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/488504#issuecomment-4845159929
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What I also don't understand, is why do you have to build `wget` by yourselves? Why isn't it available for you from Hydra's cache? In any case, I'd report this issue in [wget's bugs mailing list](https://lists.gnu.org/mailman/listinfo/bug-wget).
