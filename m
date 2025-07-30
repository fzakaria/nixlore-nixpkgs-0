From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 86Box: libgs support missing
Date: Wed, 30 Jul 2025 21:57:11 +0000
Message-ID: <429663.c3137933081@nixpkgs.nixlore.dev>
In-Reply-To: <429663@nixpkgs.nixlore.dev>
References: <429663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/429663#issuecomment-3137933081
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We're missing a package - we need both `Ghostscript` (present) and `ghostPCL` (missing) to be in nixpkgs.

This is the code that looks out for the needed dynamic libraries from both packages:

https://github.com/86Box/86Box/blob/be80bd634b23a138ae4e3a703489dd320782b9e8/src/printer/prt_ps.c#L48-L66

https://github.com/user-attachments/assets/567e6fff-e6a3-4779-9dc4-8deec24493ba
