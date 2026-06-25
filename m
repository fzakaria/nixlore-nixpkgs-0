From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [26.05] Build failure: perl5Packages.ModuleCPANTSAnalyse
Date: Thu, 25 Jun 2026 06:02:45 +0000
Message-ID: <534519.c4796344291@nixpkgs.nixlore.dev>
In-Reply-To: <534519@nixpkgs.nixlore.dev>
References: <534519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/534519#issuecomment-4796344291
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

stigo> This is a security fix in Archive-Tar which revealed a bug in two tests for that package... The best approach is probably removing the failing .t file or disable tests for ModuleCPANTSAnalyse: https://github.com/Perl/perl5/issues/24452
