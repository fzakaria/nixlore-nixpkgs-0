From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: fix venv creation
Date: Fri, 31 Oct 2025 00:12:13 +0000
Message-ID: <442540.c3470768140@nixpkgs.nixlore.dev>
In-Reply-To: <442540@nixpkgs.nixlore.dev>
References: <442540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442540#issuecomment-3470768140
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This broke python313.tests.nixenv and I'm not sure if that's expected.

Thats expected behavior. now python3.withPackages (ps : []) should have base_prefix=prefix = ${python3.withPackages (ps : [])}
