From: "giorgiga" <giorgiga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages.sp_smapi: install module through modules_install
Date: Mon, 30 Nov 2026 11:45:37 +0000
Message-ID: <595522.c7277483396@nixpkgs.nixlore.dev>
In-Reply-To: <595522@nixpkgs.nixlore.dev>
References: <595522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595522#issuecomment-7277483396
X-GitHub-Login: giorgiga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not much familiar with kernel development, but I noticed the sp_smapi package does not use the `kernelModuleMakeFlags` that seem common with other modules. Should I add the flags?
