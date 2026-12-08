From: "bobberb" <bobberb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cardamum: init at 1.0.0
Date: Tue, 08 Dec 2026 06:26:45 +0000
Message-ID: <593850.c7508218121@nixpkgs.nixlore.dev>
In-Reply-To: <593850@nixpkgs.nixlore.dev>
References: <593850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593850#issuecomment-7508218121
X-GitHub-Login: bobberb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Correction to my review: I checked by building. Default features link system libsqlite3 (the rpath is needed), and `aws-lc` is required for `rustls-aws` because nixpkgs sets `AWS_LC_SYS_USE_SYSTEM`. Please ignore those two points. The Windows sqlite override and the `__darwinAllowLocalNetworking` comment remain open questions.
