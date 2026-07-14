From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] esphome-device-builder: init at 1.6.1
Date: Tue, 14 Jul 2026 15:21:38 +0000
Message-ID: <535285.c4970881071@nixpkgs.nixlore.dev>
In-Reply-To: <535285@nixpkgs.nixlore.dev>
References: <535285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535285#issuecomment-4970881071
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The device state monitor module invokes itself using a subprocess by using the interpreter itself

Patch that out to call `$out/bin/esphome-device-builder` instead.
