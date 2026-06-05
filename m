From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnat{,13,14,15,16}Packages: 25.0.0 -> 26.0.0, fix build
Date: Fri, 05 Jun 2026 11:00:16 +0000
Message-ID: <521558.c4630798892@nixpkgs.nixlore.dev>
In-Reply-To: <521558@nixpkgs.nixlore.dev>
References: <521558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521558#issuecomment-4630798892
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Managed to fix the gnatprove build failure. I had the final and prev arguments to overrideAttrs' closure argument backwards, so even though I thought I was getting gnatcoll 25, I was actually getting 26 ;-; Anyways, this means it should be ready for review now!
