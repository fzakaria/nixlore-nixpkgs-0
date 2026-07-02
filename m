From: "twoneis" <twoneis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluffychat: 2.6.0 -> 2.7.2
Date: Thu, 02 Jul 2026 14:49:17 +0000
Message-ID: <534196.c4867059430@nixpkgs.nixlore.dev>
In-Reply-To: <534196@nixpkgs.nixlore.dev>
References: <534196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534196#issuecomment-4867059430
X-GitHub-Login: twoneis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also investigated a bit more, I tried setting CXX and CC like @tebriel tried in a custom builder for webcrypto as well as the corresponding cmakeFlags; both still resulted in the same issue. My setup for testing aarch64 is still very slow, I will continue to look into it more but I appreciate any help possible with this.
