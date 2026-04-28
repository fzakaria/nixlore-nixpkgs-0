From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] equibop: port some changes from vesktop
Date: Tue, 28 Apr 2026 09:36:05 +0000
Message-ID: <509523.c4334046409@nixpkgs.nixlore.dev>
In-Reply-To: <509523@nixpkgs.nixlore.dev>
References: <509523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509523#issuecomment-4334046409
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Any reason why the `LD_LIBRARY_PATH` prefix was removed when wrapping? Does the autopatchelf hook do it itself or something?

I think I just copied wrapper args from Vencord. Anyway, why would a Discord client need GCC at runtime? arRPC seems to work fine without it
