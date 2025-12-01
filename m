From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flint: 3.3.1 -> 3.4.0
Date: Mon, 01 Dec 2025 11:06:10 +0000
Message-ID: <466680.c3595932873@nixpkgs.nixlore.dev>
In-Reply-To: <466680@nixpkgs.nixlore.dev>
References: <466680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466680#issuecomment-3595932873
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like `mpfr_mat` has been removed in FLINT 3.4.0, causing `sage` to fail to build. https://github.com/sagemath/sage/pull/41237
