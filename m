From: "SchweGELBin" <SchweGELBin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: orca-slicer: Crashes and No preview
Date: Tue, 09 Jun 2026 19:25:40 +0000
Message-ID: <513195.c4663277924@nixpkgs.nixlore.dev>
In-Reply-To: <513195@nixpkgs.nixlore.dev>
References: <513195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/513195#issuecomment-4663277924
X-GitHub-Login: SchweGELBin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for your analysis.
I can confirm that reverting commit https://github.com/NixOS/nixpkgs/commit/25a9fcf472b40915d49a9f9524806a5cb2370cb1 fixes this issue - for now.
I'm using a NVIDIA GPU, so the problem can't be directly related to AMD.
