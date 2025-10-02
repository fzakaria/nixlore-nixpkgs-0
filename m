From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] diffutils: fix tests on pkgsMusl.pkgsLLVM
Date: Thu, 02 Oct 2025 08:15:39 +0000
Message-ID: <446393.c3359786093@nixpkgs.nixlore.dev>
In-Reply-To: <446393@nixpkgs.nixlore.dev>
References: <446393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446393#issuecomment-3359786093
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can immediately unconditionalize it on `staging`.  Here it wouldn't be possible because of the rebuild amount.
