From: "MasonM" <MasonM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: docker: docker-in-docker fails on Linux Kernel (6.17)
Date: Mon, 15 Dec 2025 02:57:35 +0000
Message-ID: <451967.c3652682927@nixpkgs.nixlore.dev>
In-Reply-To: <451967@nixpkgs.nixlore.dev>
References: <451967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/451967#issuecomment-3652682927
X-GitHub-Login: MasonM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran into this too on NixOS 25.11 and kernel 6.18. This fixed it for me: https://github.com/MasonM/dotfiles/commit/9aaa17694544f57eb00a6dea8ca79ea37d0f5846
