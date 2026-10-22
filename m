From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unreproducible Package: bcachefs-tools
Date: Thu, 22 Oct 2026 18:47:46 +0000
Message-ID: <458071.c6348619284@nixpkgs.nixlore.dev>
In-Reply-To: <458071@nixpkgs.nixlore.dev>
References: <458071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/458071#issuecomment-6348619284
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can possibly fix the issue if we install the shell completions synchronously, I have a commit on my branch https://github.com/siraben/nixpkgs/commit/78834364dbf18d73329e454b51599889e12f887d . patchelf previously could find an executable that is still busy and fail with ETXTBSY.
