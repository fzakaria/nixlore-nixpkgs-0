From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Insecure allow requires versioned package name.
Date: Thu, 19 Mar 2026 18:12:49 +0000
Message-ID: <500776.c4092266804@nixpkgs.nixlore.dev>
In-Reply-To: <500776@nixpkgs.nixlore.dev>
References: <500776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/500776#issuecomment-4092266804
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Presumably you need to do `"openclaw-${pkgs.openclaw.version}"`, as you're (correctly) not doing `with pkgs` globally.
