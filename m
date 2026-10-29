From: "waltmck" <waltmck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pip: make vendored certifi prefer the system CA bundle
Date: Thu, 29 Oct 2026 00:43:35 +0000
Message-ID: <576525.c6484658837@nixpkgs.nixlore.dev>
In-Reply-To: <576525@nixpkgs.nixlore.dev>
References: <576525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576525#issuecomment-6484658837
X-GitHub-Login: waltmck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would like to see this get merged. I added the roots of the compromised eMudhra intermediate certs to `security.pki.caCertificateBlacklist`, but I realize that this does not currently apply to Python apps like `sabnzbd`. This is unsafe default behavior for that module as currently written.
