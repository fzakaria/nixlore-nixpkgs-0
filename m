From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.tuya-device-handlers: init at 0.0.10
Date: Sat, 28 Mar 2026 14:18:09 +0000
Message-ID: <502801.c4148153373@nixpkgs.nixlore.dev>
In-Reply-To: <502801@nixpkgs.nixlore.dev>
References: <502801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502801#issuecomment-4148153373
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> test_diagnostics.py: entity ordering differs because Python 3.14 schedules async platform setup differently than 3.13.

But doesn't upstream also use 3.14?

> test_device_diagnostics[tdq_9htyiowaf5rtdhrv] and test_platform_setup_and_discovery: PyPI sdist translations differ from source strings.json ("Power-on behavior" vs "Power on behavior").

That often happens on point releases. I assume it will be fixed by Home Assistant 2026.4?
