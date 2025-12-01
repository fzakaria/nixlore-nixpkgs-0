From: "wariuccio" <wariuccio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mqtt-exporter: ImportError: cannot import name 'main' from 'mqtt_exporter.main'
Date: Mon, 01 Dec 2025 09:37:40 +0000
Message-ID: <466532.c3595526009@nixpkgs.nixlore.dev>
In-Reply-To: <466532@nixpkgs.nixlore.dev>
References: <466532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/466532#issuecomment-3595526009
X-GitHub-Login: wariuccio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PR to upstream to fix the issue: https://github.com/NixOS/nixpkgs/issues/466532

In case someone needs it this is the patch to workaround the issue entirely on the nixpkgs side
https://github.com/NixOS/nixpkgs/commit/ee8b15348e22dd2cf6b31413782b4fde0bcfb2d6.diff
