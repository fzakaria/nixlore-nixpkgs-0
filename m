From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] [python-updates] major updates 2026-08-18
Date: Fri, 16 Oct 2026 07:31:00 +0000
Message-ID: <554025.c6210441847@nixpkgs.nixlore.dev>
In-Reply-To: <554025@nixpkgs.nixlore.dev>
References: <554025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554025#issuecomment-6210441847
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe we need some better automation for these.  A simple workflow I propose: if a package updated by python-updates fails to build, let's retry the build with update of this single package reverted and if that succeeds, just omit that breaking commit.

I accidentally found and reverted 4 such cases in the past several hours.  Manually.  (I was only really looking at regressions with many reverse dependencies; there will be many more such cases surely.)
