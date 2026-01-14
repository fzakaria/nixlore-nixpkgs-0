From: "karol-broda" <karol-broda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] hytale-launcher: init at 2026.03.03-a4f6003
Date: Wed, 14 Jan 2026 17:51:11 +0000
Message-ID: <479368.c3750856579@nixpkgs.nixlore.dev>
In-Reply-To: <479368@nixpkgs.nixlore.dev>
References: <479368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479368#issuecomment-3750856579
X-GitHub-Login: karol-broda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i found some stuff while digging around in the binary, like more details on the teckstack:
the go part uses these dependencies (probably not only just what i could find):
github.com/wailsapp/wails/v2
github.com/getsentry/sentry-go
github.com/itchio/wharf
github.com/godbus/dbus/v5
github.com/pkg/browser

and the js/vue frontend uses Vue 3 + Vue Router + Pinia + Vue i18n

and i found it reading these env vars:
HYTALE_LAUNCHER_DEBUG_LOGGING
HYTALE_LAUNCHER_OS
HYTALE_LAUNCHER_ARCH
HYTALE_LAUNCHER_NO_TEST_RUN_BINARIES
