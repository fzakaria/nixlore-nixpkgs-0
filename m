From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] esphome-device-builder: init at 1.6.1
Date: Mon, 29 Jun 2026 15:57:00 +0000
Message-ID: <535285.c4834489656@nixpkgs.nixlore.dev>
In-Reply-To: <535285@nixpkgs.nixlore.dev>
References: <535285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535285#issuecomment-4834489656
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After further digging, it appears that the affected boards are all LibreTiny boards. If I understand correctly, ESPHome fetches the LibreTiny framework directly from GitHub (via platformio) at runtime, which would obviously fail in the sandbox. This theory sounds quite likely, but it doesn't explain why the test failures appeared only now and not earlier and on other platforms.
