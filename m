From: "TurnrDev" <TurnrDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitkraken: 12.4.1 -> 12.6.0
Date: Wed, 14 Oct 2026 09:16:31 +0000
Message-ID: <565120.r5515668159@nixpkgs.nixlore.dev>
In-Reply-To: <565120@nixpkgs.nixlore.dev>
References: <565120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565120#pullrequestreview-5515668159
X-GitHub-Login: TurnrDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I tried testing 12.5.0 and got some gross meda/glibc errors
[Pasted text(20261014-085935).txt](https://github.com/user-attachments/files/33427394/Pasted.text.20261014-085935.txt)

Tested GitKraken 12.6.0 on NixOS unstable.

The application launches without the Mesa/GLIBC errors previously encountered when testing 12.5.0.

There are still Node.js deprecation warnings and unhandled promise rejections, including `Pull request autofetch cancelled to avoid rate limit`. These appear to originate from GitKraken's upstream application code rather than the Nix packaging.

I'm happy

@NixOS/nixpkgs-merge-bot merge

Reviewed-by: TurnrDev <TurnrDev@users.noreply.github.com>
