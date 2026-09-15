From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nginxStable: 1.30.4 -> 1.30.5, nginxMainline: 1.31.4 -> 1.31.5
Date: Tue, 15 Sep 2026 17:19:33 +0000
Message-ID: <563625.c5684774680@nixpkgs.nixlore.dev>
In-Reply-To: <563625@nixpkgs.nixlore.dev>
References: <563625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563625#issuecomment-5684774680
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From what I can tell, we're not affected by the vulnerability, but still good to update:

> When using HTTP/3 with OpenSSL versions 3.5.0 and earlier under certain configurations, a limited heap buffer overflow could happen [...]

we use OpenSSL 3.6.3 on 26.05 and OpenSSL 3.6.4 on unstable
