From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-custom-components.pirate-weather: init at 1.8.3
Date: Sat, 04 Oct 2025 10:35:56 +0000
Message-ID: <447709.c3368111833@nixpkgs.nixlore.dev>
In-Reply-To: <447709@nixpkgs.nixlore.dev>
References: <447709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447709#issuecomment-3368111833
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please enable the tests.

Per https://github.com/Pirate-Weather/pirate-weather-ha/blob/master/requirements_test.txt this requires

- pytestCheckHook
- pytest-asyncio
- pytest-homeassistant-custom-component.

If you're not sure how to set up tests, check other components.
