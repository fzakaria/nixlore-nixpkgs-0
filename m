From: "dpaulat" <dpaulat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: supercell-wx
Date: Wed, 19 Aug 2026 02:03:21 +0000
Message-ID: <554042.c5336614187@nixpkgs.nixlore.dev>
In-Reply-To: <554042@nixpkgs.nixlore.dev>
References: <554042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/554042#issuecomment-5336614187
X-GitHub-Login: dpaulat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can reproduce this. It looks to be due to a transitive include. An upstream dependency changed, and no longer includes the requisite header file. I'll be submitting a pull request shortly to address.
