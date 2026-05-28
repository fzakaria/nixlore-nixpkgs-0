From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mesa: fix timeout on Darwin
Date: Thu, 28 May 2026 08:46:44 +0000
Message-ID: <519195.c4562265076@nixpkgs.nixlore.dev>
In-Reply-To: <519195@nixpkgs.nixlore.dev>
References: <519195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519195#issuecomment-4562265076
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `st_mtim` thing was fixed by PR https://github.com/NixOS/nixpkgs/pull/522023
I believe, so we should drop that part.  EDIT: done.
