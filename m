From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pybind11_3: init at 3.0.1
Date: Wed, 10 Sep 2025 04:33:45 +0000
Message-ID: <438171.c3273286191@nixpkgs.nixlore.dev>
In-Reply-To: <438171@nixpkgs.nixlore.dev>
References: <438171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438171#issuecomment-3273286191
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don’t think this is the right approach, given:

> pybind11 v3.0 introduces major new features, but the vast majority of existing extensions are expected to build and run without modification.

I will test the bump.
