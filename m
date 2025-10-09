From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages: eval and build
Date: Thu, 09 Oct 2025 16:15:54 +0000
Message-ID: <437199.c3386551800@nixpkgs.nixlore.dev>
In-Reply-To: <437199@nixpkgs.nixlore.dev>
References: <437199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437199#issuecomment-3386551800
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm honestly worried that adding almost 100k jobs permanently won't be cheap for the infra even if the jobs themselves are "cheap" (which I assume).  Even nowadays for *-linux we're typically blocked on the central parts and aren't able to fully utilize the builders (sometimes aarch64-linux:big-parallel is an exception).
