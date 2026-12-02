From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mcg: init at 4.0.2
Date: Wed, 02 Dec 2026 10:19:50 +0000
Message-ID: <509402.c7342310005@nixpkgs.nixlore.dev>
In-Reply-To: <509402@nixpkgs.nixlore.dev>
References: <509402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509402#issuecomment-7342310005
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased to remove the now-unnecessary `__structuredAttrs = true;`. This is currently failing to build because of https://github.com/NixOS/nixpkgs/pull/596538.
