From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: universal-android-debloater: Crash in wgpu-core
Date: Wed, 28 Jan 2026 16:24:08 +0000
Message-ID: <484118.c3812292034@nixpkgs.nixlore.dev>
In-Reply-To: <484118@nixpkgs.nixlore.dev>
References: <484118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/484118#issuecomment-3812292034
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The version from the master branch works fine and outputs the expected `/build/universal-android-debloater-1.2.0-vendor` path in the warning about XSETTINGS.

I'm pretty sure this means you have a problem in your OS configuration. Let's try to wait until the following PR reaches the `nixos-25.11` branch:

- https://github.com/NixOS/nixpkgs/pull/484774
