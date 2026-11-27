From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] comlink 6: init at 1.0.3
Date: Fri, 27 Nov 2026 16:34:13 +0000
Message-ID: <588955.r6090513140@nixpkgs.nixlore.dev>
In-Reply-To: <588955@nixpkgs.nixlore.dev>
References: <588955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588955#pullrequestreview-6090513140
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I've built and run this in a VM. A few requested fixes below.

I think it's worth making much more explicit that this _isn't_ the application, just an installer for the application that then gets downloaded and installed into `~/CommLink6`. That's not a problem, per se, but it is _really_ unusual as a packaging mechanism in Nixpkgs. At the least, I'd rename the attribute to `commlink6-installer` or similar.

The naming also isn't quite right: this is version 1.0.3 of the installer for (currently) version 1.15.0 of an application called (in various places) Commlink, Commlink6 or CommLink6. I'd drop the `_` from the attribute name and the `-` from the package name.

In any case, I'm not at all convinced this is a good package to include in Nixpkgs per https://github.com/NixOS/nixpkgs/tree/master/pkgs#quick-start-to-adding-a-package. In particular, it doesn't seem likely to me that this will have many users at all from the Nixpkgs community.
