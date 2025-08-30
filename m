From: "woile" <woile@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/cups-pdf: funny module system eval error
Date: Sat, 30 Aug 2025 07:05:00 +0000
Message-ID: <438459.c3239017582@nixpkgs.nixlore.dev>
In-Reply-To: <438459@nixpkgs.nixlore.dev>
References: <438459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/438459#issuecomment-3239017582
X-GitHub-Login: woile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just hit the same issue after updating unstable to latest.

As of now, disabling cups-pdf fixes the issue:
```diff
- services.printing.cups-pdf.enable = true;
+ services.printing.cups-pdf.enable = false;
```
