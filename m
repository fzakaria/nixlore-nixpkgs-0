From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yasr: fix build with gcc15
Date: Fri, 24 Apr 2026 23:20:06 +0000
Message-ID: <511186.c4316980135@nixpkgs.nixlore.dev>
In-Reply-To: <511186@nixpkgs.nixlore.dev>
References: <511186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511186#issuecomment-4316980135
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I understand that, it just feels wrong for me to require a separate program already installed on the users path to be there for it to function. Especially since the default behaviour without any `yasr.conf` file existing is for it to use eflite. Having the wrapper just means that it correctly works when people call things like `nix run nixpkgs#yasr`. @sigmanificient do you have any thoughts?
