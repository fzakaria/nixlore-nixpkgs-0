From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plover_5: 5.0.0.dev2 -> 5.3.0, fix darwin build
Date: Thu, 07 May 2026 07:41:54 +0000
Message-ID: <514946.c4395147971@nixpkgs.nixlore.dev>
In-Reply-To: <514946@nixpkgs.nixlore.dev>
References: <514946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514946#issuecomment-4395147971
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Whoops, saw the `RuntimeError: libshiboken: Please destroy the QApplication singleton before creating a new QApplication instance` rather than the actual error at the top. Doing the standard `chmod a+rw /dev/uinput` fixed it.
