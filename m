From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.psycopg: don't use pytest-randomly
Date: Tue, 06 Jan 2026 22:17:21 +0000
Message-ID: <477564.c3716567572@nixpkgs.nixlore.dev>
In-Reply-To: <477564@nixpkgs.nixlore.dev>
References: <477564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477564#issuecomment-3716567572
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pytest-randomly depends on flask-sqlalchemy but that package fails to build with sqlalchemy_1_4. This means we'd have to also e.g. disable pytest-randomly's tests when overriding sqlalchemy.
