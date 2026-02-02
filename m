From: "de11n" <de11n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-cloud-sdk: rewrite vendored CA bundles
Date: Mon, 02 Feb 2026 14:09:23 +0000
Message-ID: <484666.c3835361633@nixpkgs.nixlore.dev>
In-Reply-To: <484666@nixpkgs.nixlore.dev>
References: <484666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484666#issuecomment-3835361633
X-GitHub-Login: de11n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`cacert` is a central authority of what certs to trust. Making sure programs use that instead of their own vendored copies makes it easier for enterprises or very security-conscious users to expand or reduce the trust.
