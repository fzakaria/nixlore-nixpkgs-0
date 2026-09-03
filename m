From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: Vendored Chromium/Electron versions
Date: Thu, 03 Sep 2026 12:28:57 +0000
Message-ID: <559231.c5525759859@nixpkgs.nixlore.dev>
In-Reply-To: <559231@nixpkgs.nixlore.dev>
References: <559231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/559231#issuecomment-5525759859
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For betaflight-configurator, NW.js 0.72.0 / Chromium 109.0.5414.87 is bundled along with it but Nixpkgs deletes every bundled lib*.so so we actually exec NW.js 0.102.1 / Chromium 139.0.7258.128.

For emuflight-configurator, I see NW.js 0.50.3 / Chromium 87.0.4280.141, but because of the wrapper we override it and use NW.js 0.102.1 / Chromium 139.0.7258.128 instead
