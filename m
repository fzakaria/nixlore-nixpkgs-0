From: "vavakado" <vavakado@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] u2c: init at 2.25-unstable-2026-10-05
Date: Tue, 01 Dec 2026 12:44:27 +0000
Message-ID: <595419.c7311577665@nixpkgs.nixlore.dev>
In-Reply-To: <595419@nixpkgs.nixlore.dev>
References: <595419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595419#issuecomment-7311577665
X-GitHub-Login: vavakado
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree with shelvacu, we shouldn't have u2c share the version with copyparty  as there were unannounced significant/breaking changes to u2c without bumping the MAJOR version of copyparty.
