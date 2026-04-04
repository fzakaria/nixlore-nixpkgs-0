From: "leo60228" <leo60228@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: curl: c-ares support breaks darwin sandbox
Date: Sat, 04 Apr 2026 21:19:12 +0000
Message-ID: <462625.c4187764813@nixpkgs.nixlore.dev>
In-Reply-To: <462625@nixpkgs.nixlore.dev>
References: <462625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/462625#issuecomment-4187764813
X-GitHub-Login: leo60228
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

curl 8.20.0 will default to using getaddrinfo for A/AAAA records when c-ares is enabled: https://eissing.org/icing/posts/curl-dns-options/

c-ares will be required for ECH support, and the curl developers expect distributions to enable it.
