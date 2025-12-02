From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-25.11] c-ares: fix IPv6 link-local DNS server support
Date: Tue, 02 Dec 2025 01:02:32 +0000
Message-ID: <462883.c3599644783@nixpkgs.nixlore.dev>
In-Reply-To: <462883@nixpkgs.nixlore.dev>
References: <462883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462883#issuecomment-3599644783
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The bug is still present for anything using c-ares. It’s just not as important now that curl is not using it by default.
