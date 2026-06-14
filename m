From: "mschuwalow" <mschuwalow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cups-kyodialog: 9.4 -> 10.1
Date: Sun, 14 Jun 2026 00:36:27 +0000
Message-ID: <526756.c4700237172@nixpkgs.nixlore.dev>
In-Reply-To: <526756@nixpkgs.nixlore.dev>
References: <526756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526756#issuecomment-4700237172
X-GitHub-Login: mschuwalow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would it also be possible to fix this module so that it's easier to override from an overlay? I've attached a patch for your consideration.
> 
> [cups-kyodialog.txt](https://github.com/user-attachments/files/28550216/cups-kyodialog.txt)

Done. I made kyodialog_version and date top-level attrs, instead of putting them in passthrough. I'm under the impression that passthrough is not used for attrs that impact the derivation itself, but I may be wrong there.
