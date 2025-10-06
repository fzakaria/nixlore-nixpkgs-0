From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: intel-graphics-compiler
Date: Mon, 06 Oct 2025 12:53:25 +0000
Message-ID: <448304.c3371489997@nixpkgs.nixlore.dev>
In-Reply-To: <448304@nixpkgs.nixlore.dev>
References: <448304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/448304#issuecomment-3371489997
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you take a closer look at the logs, you will notice that intel-graphics-compiler fails to build which is a dependency of intel-compute-runtime. Luckily I maintain both.
