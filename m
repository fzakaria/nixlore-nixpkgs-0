From: "poyo86" <poyo86@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] virtualgamepad-pc: init at 0.4.1
Date: Tue, 13 Jan 2026 10:25:37 +0000
Message-ID: <473749.rc2685777309@nixpkgs.nixlore.dev>
In-Reply-To: <473749.rc2684944947@nixpkgs.nixlore.dev>
References: <473749@nixpkgs.nixlore.dev> <473749.rc2684944947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473749#discussion_r2685777309
X-GitHub-Login: poyo86
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/virtualgamepad-pc/qrcodegen.patch b/pkgs/by-name/vi/virtualgamepad-pc/qrcodegen.patch

qrcodegen is already packaged in nixpkgs as qrcodegencpp, however without the patch it tries to build it and link it from source. The patch is to avoid that and instead use the nixpkgs version. qrcodegencpp is a statically linked library though, so I'm not sure how much it matters to use the nixpkgs version, but I found it preferrable.
