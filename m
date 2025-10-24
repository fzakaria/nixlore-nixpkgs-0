From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.scipy: use Accelerate on darwin
Date: Fri, 24 Oct 2025 02:04:16 +0000
Message-ID: <455057.c3440428871@nixpkgs.nixlore.dev>
In-Reply-To: <455057@nixpkgs.nixlore.dev>
References: <455057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455057#issuecomment-3440428871
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this will lead to another topic: should we switch blas/lapack provider to accelerate on darwin platform. 
(like libGL). 

For scipy, accelerate win opennblas in performence.
Treewide, accelerate may has compatibility problems with existing packages.
