From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ente-auth: patch out Werror
Date: Sun, 12 Oct 2025 11:21:58 +0000
Message-ID: <451301.c3394193362@nixpkgs.nixlore.dev>
In-Reply-To: <451301@nixpkgs.nixlore.dev>
References: <451301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451301#issuecomment-3394193362
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is disabling Werror for ente-auth itself, not just the dependency.

Any suggestions for disabling it only for the flutter_secure_storage_linux?
(The linked comment is from a similar error in another project, both use flutter_secure_storage_linux)

Related issue:
https://github.com/juliansteenbakker/flutter_secure_storage/issues/965
Not sure what would be the best long term solution
