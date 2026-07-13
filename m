From: "peigongdsd" <peigongdsd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phantun: init at 0.8.1
Date: Mon, 13 Jul 2026 10:22:56 +0000
Message-ID: <541123.c4956940266@nixpkgs.nixlore.dev>
In-Reply-To: <541123@nixpkgs.nixlore.dev>
References: <541123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541123#issuecomment-4956940266
X-GitHub-Login: peigongdsd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Refined version check as suggested. Now for this package:

- versionCheckHook checks phantun_client
- postVersionCheck checks phantun_server

Actually the checking is just for making sure the generated binary does run
