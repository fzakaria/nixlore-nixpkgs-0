From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] esphome-device-builder: init at 1.6.1
Date: Tue, 14 Jul 2026 15:03:23 +0000
Message-ID: <535285.c4970693059@nixpkgs.nixlore.dev>
In-Reply-To: <535285@nixpkgs.nixlore.dev>
References: <535285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535285#issuecomment-4970693059
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let's assume that yes, add an appropriate override to `pkgs.esphome`, and also to `pkgs.esphome-device-builder`, using `esphome.passthru.packageOverride` or so. We could additionally set `meta.broken = lib.versionAtLeast paho-mqtt.version "2"`.
