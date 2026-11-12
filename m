From: "thesn10" <thesn10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] barman, python3Packages.marimo: fix build with uv-build 0.13
Date: Thu, 12 Nov 2026 01:18:29 +0000
Message-ID: <586978.c6811507998@nixpkgs.nixlore.dev>
In-Reply-To: <586978@nixpkgs.nixlore.dev>
References: <586978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586978#issuecomment-6811507998
X-GitHub-Login: thesn10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dmadisetti thanks for trying to upstream the patch 👍 
protobuf is not an upstream dep of marimo. marimo (and barman) just had the same uv-build version error so i thought i'd fix it in one go. A seperate PR wouldve been cleaner tho
