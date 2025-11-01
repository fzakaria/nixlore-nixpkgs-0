From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libffi: link tsan tests with pthread library on FreeBSD
Date: Sat, 01 Nov 2025 04:18:19 +0000
Message-ID: <457372.c3475745118@nixpkgs.nixlore.dev>
In-Reply-To: <457372@nixpkgs.nixlore.dev>
References: <457372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457372#issuecomment-3475745118
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do think that the rebuild churn is enough that this is going to be a problem, but only if it targets master. Can you repoint this PR at staging?
