From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-custom-components.oref_alert: 4.1.1 -> 6.14.0
Date: Thu, 26 Mar 2026 00:29:25 +0000
Message-ID: <501935.c4130721840@nixpkgs.nixlore.dev>
In-Reply-To: <501935@nixpkgs.nixlore.dev>
References: <501935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501935#issuecomment-4130721840
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried disabling the tests and enabling the integration, got this error:
` OSError: [Errno 30] Read-only file system: '/var/lib/hass/custom_components/oref_alert/cards/oref-alert-polygons.js'`

I wonder if that's also an issue in the tests.
