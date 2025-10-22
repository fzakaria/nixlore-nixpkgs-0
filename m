From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] selfoss: Fix module
Date: Wed, 22 Oct 2025 23:50:45 +0000
Message-ID: <453595.c3434582256@nixpkgs.nixlore.dev>
In-Reply-To: <453595@nixpkgs.nixlore.dev>
References: <453595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453595#issuecomment-3434582256
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks.

Ideally, we would migrate the NixOS module to immutable root like https://github.com/fossar/selfoss/wiki/Declarative-installation-on-NixOS#using-nightly-releases-of-selfoss-with-immutable-root now that Nixpkgs contains https://github.com/fossar/selfoss/pull/1043 but at least this fixes the incorrect wiki instructions.
