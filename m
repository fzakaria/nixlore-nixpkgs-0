From: "tymscar" <tymscar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] daktari: init at 0.0.319
Date: Sun, 05 Apr 2026 23:01:08 +0000
Message-ID: <503764.c4189675446@nixpkgs.nixlore.dev>
In-Reply-To: <503764@nixpkgs.nixlore.dev>
References: <503764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503764#issuecomment-4189675446
X-GitHub-Login: tymscar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good catch @tree-sapii and @EpicEric !

I was sloppy with that sed, and I didnt realise there were lines like `pyobjc-core==12.1; sys_platform == 'darwin'` where I would basically drop the system part. That's why it broke on Linux. Did it the right nix way now :)
