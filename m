From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cacert: 3.126 -> 3.131.1
Date: Tue, 20 Oct 2026 17:38:28 +0000
Message-ID: <576347.c6297189627@nixpkgs.nixlore.dev>
In-Reply-To: <576347@nixpkgs.nixlore.dev>
References: <576347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576347#issuecomment-6297189627
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While the trust store is important, what matters is to enumerate all verifiers, e.g. some vendored cert bundles still consult OpenSSL for revocation data.
