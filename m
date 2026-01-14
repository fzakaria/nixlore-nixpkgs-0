From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop: add Language setting
Date: Wed, 14 Jan 2026 00:55:39 +0000
Message-ID: <479753.c3747194419@nixpkgs.nixlore.dev>
In-Reply-To: <479753@nixpkgs.nixlore.dev>
References: <479753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479753#issuecomment-3747194419
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Instead of adding an override that allows setting a specific language, can we make it work with [the system-wide i18n configuration](https://search.nixos.org/options?channel=25.11&show=i18n.defaultLocale&query=i18n)?
