From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.qcodes: 0.54.4 -> 0.55.0
Date: Fri, 27 Feb 2026 22:19:31 +0000
Message-ID: <494827.c3975428600@nixpkgs.nixlore.dev>
In-Reply-To: <494827@nixpkgs.nixlore.dev>
References: <494827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494827#issuecomment-3975428600
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why's "-Wignore::DeprecationWarning" not working for this?

It fails in an earlier stage, so it's not caught (and ignored) by the pytest mechanism.
