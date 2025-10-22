From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] darwin.mkAppleDerivation: use `lib.extendMkDerivation`
Date: Wed, 22 Oct 2025 01:34:57 +0000
Message-ID: <453094.r3363338135@nixpkgs.nixlore.dev>
In-Reply-To: <453094@nixpkgs.nixlore.dev>
References: <453094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453094#pullrequestreview-3363338135
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This seems fine. Longer term, the source releases should move towards using an internal SDK with Swift Build. That would get rid of the private headers stuff and the need to maintain our own Meson builds.

Reviewed-by: reckenrode <reckenrode@users.noreply.github.com>
