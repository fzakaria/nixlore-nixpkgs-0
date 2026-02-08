From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/murmur: Rework TLS settings and simplify use of ACME certificates
Date: Sun, 08 Feb 2026 20:21:27 +0000
Message-ID: <445715.r3770307333@nixpkgs.nixlore.dev>
In-Reply-To: <445715@nixpkgs.nixlore.dev>
References: <445715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445715#pullrequestreview-3770307333
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should probably include some form of reload or restart of the murmur service. I don't think what the `after` or `wants` does is enough for that.

https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/security/acme/default.md#ensuring-dependencies-for-services-that-need-to-be-reloaded-when-a-certificate-changes-module-security-acme-reload-dependencies
