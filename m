From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dart: 3.9.4 -> 3.10.4
Date: Thu, 18 Dec 2025 13:51:42 +0000
Message-ID: <462771.c3670388419@nixpkgs.nixlore.dev>
In-Reply-To: <462771@nixpkgs.nixlore.dev>
References: <462771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462771#issuecomment-3670388419
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If we’re using prebuilt binary now then should set sourceProvenance.

We are using the same prebuilt sass binary as before, we are just not executing it with our dart anymore but with the dart runtime shipped with it.
