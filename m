From: "tshakah" <tshakah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] music-assistant: 2.6.0 -> 2.6.2, librespot-ma: 0.6.0-unstable-2025-08-10 -> 0.7.1-unstable-2025-11-06
Date: Wed, 12 Nov 2025 20:22:54 +0000
Message-ID: <458500.c3523759184@nixpkgs.nixlore.dev>
In-Reply-To: <458500@nixpkgs.nixlore.dev>
References: <458500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458500#issuecomment-3523759184
X-GitHub-Login: tshakah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there a working example for this? If I try with 25.05 I get an error saying check-auth isn't available for librespot 0.6.0:
```
Failed to verify credentials on Librespot: Error parsing command line options: Unrecognized option: 'check-auth'

librespot 0.6.0 VERGEN_IDEMPOTENT_OUTPUT (Built on 1980-01-01, Build ID: 315532800, Profile: release)
```

But if I use `services.music-assistant.package = unstable.music-assistant;` then I get `expected str, bytes or os.PathLike object, not NoneType`

(Both these errors are when I click save after clicking "authenticate with spotify")
