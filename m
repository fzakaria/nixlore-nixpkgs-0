From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libreoffice: import upstream patch in the hope to fix unpacking flakyness
Date: Thu, 17 Sep 2026 23:58:25 +0000
Message-ID: <564332.c5722856948@nixpkgs.nixlore.dev>
In-Reply-To: <564332@nixpkgs.nixlore.dev>
References: <564332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564332#issuecomment-5722856948
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build-time `fonts.conf` is for tests. It doesn't fix _all_ the problems with missing fonts in tests, but it improves the situation a lot.

Runtime it is supposed to use the system or user `fonts.conf`
