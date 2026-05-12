From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] bazaar: 0.7.8 -> 0.7.15
Date: Tue, 12 May 2026 09:56:49 +0000
Message-ID: <493892.c4429349051@nixpkgs.nixlore.dev>
In-Reply-To: <493892@nixpkgs.nixlore.dev>
References: <493892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493892#issuecomment-4429349051
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This merged into the target branch currently doesn't build (on x86_64-linux), e.g. shown by CI in https://github.com/NixOS/nixpkgs/pull/493892/checks?check_run_id=75156747147

I think the relevant part is
```
Error: babel library not found.
Install it with: pip install babel
```
