From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mbedtls_4: init at 4.1.0
Date: Thu, 07 May 2026 02:07:15 +0000
Message-ID: <509801.r4240790944@nixpkgs.nixlore.dev>
In-Reply-To: <509801@nixpkgs.nixlore.dev>
References: <509801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509801#pullrequestreview-4240790944
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Overriding nixpkgs-vet here is fine, given the specific checks involved and that this isn't really a new package.

_Normally_ we favor updating packages over adding new versioned attributes, but given that this blocks a fix for #517209 (remote code execution via local network without authentication, given default settings), that this is a major update to a package that is often depended on, and that we are in a breaking changes freeze now, I think adding a new attribute is probably the right call.

Reviewed-by: mdaniels5757 <mdaniels5757@users.noreply.github.com>
