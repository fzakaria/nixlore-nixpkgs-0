From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python-kadmin-rs: remove explicit pythonImportsCheckHook, modernize
Date: Mon, 10 Aug 2026 02:57:50 +0000
Message-ID: <550633.c5235383249@nixpkgs.nixlore.dev>
In-Reply-To: <550633@nixpkgs.nixlore.dev>
References: <550633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550633#issuecomment-5235383249
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rissson "pythonImportsCheckHook is automatically added via buildPythonPackage." 
So the check still runs, but the explicit entry in `nativeBuildInputs` was redundant.
