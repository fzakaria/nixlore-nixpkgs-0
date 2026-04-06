From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buttplug-lite: init at 2.5.5
Date: Mon, 06 Apr 2026 04:01:45 +0000
Message-ID: <507021.c4190228873@nixpkgs.nixlore.dev>
In-Reply-To: <507021@nixpkgs.nixlore.dev>
References: <507021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507021#issuecomment-4190228873
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> No builds for Darwin, i assume because of the X11 and Wayland stuff, which i assume dont exist for darwin. How should i handle this and does it need something else for darwin specifically?

x11 stuff _is_ available on Mac, the ones that aren't are Wayland and Udev. let's maybe try filtering them with `lib.optionals stdenv.hostPlatform.isLinux`
