From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sbclPackages.*: fix various build breaks from SBCL 2.6.0
Date: Mon, 16 Feb 2026 21:38:44 +0000
Message-ID: <491068.c3910620191@nixpkgs.nixlore.dev>
In-Reply-To: <491068@nixpkgs.nixlore.dev>
References: <491068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491068#issuecomment-3910620191
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think your patch might be actually a good step towards restoring full cl-ana after the bump where Quicklisp presumably hit the same issue as you fixed and pared down what systems are listed. But for that I probably want a cl-ana user who knows how «it is working» looks like!
