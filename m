From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: disable deprecated `CRYPTO_USER_API`
Date: Thu, 30 Apr 2026 12:56:03 +0000
Message-ID: <515048.c4352623001@nixpkgs.nixlore.dev>
In-Reply-To: <515048@nixpkgs.nixlore.dev>
References: <515048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515048#issuecomment-4352623001
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

systemd removed any usage of kernel crypto apis back in 2022

https://github.com/systemd/systemd/commit/2c3794f4228162c9bfd9e10886590d9f5b1920d7
