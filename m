From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: signal-desktop: does not honor system theme preference anymore
Date: Sun, 31 May 2026 00:18:53 +0000
Message-ID: <524852.c4585242371@nixpkgs.nixlore.dev>
In-Reply-To: <524852@nixpkgs.nixlore.dev>
References: <524852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/524852#issuecomment-4585242371
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to be an upstream issue with Chromium

[chromium#462191707](https://issues.chromium.org/issues/462191707)
https://github.com/electron/electron/issues/48736

The comments point the problem to be related to having multiple portal backends, so you could try disabling one if that's your case
