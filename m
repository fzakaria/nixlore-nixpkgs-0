From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librewolf-bin-unwrapped: 150.0.1-1 -> 150.0.2-1
Date: Mon, 11 May 2026 14:52:26 +0000
Message-ID: <518061.c4421825617@nixpkgs.nixlore.dev>
In-Reply-To: <518061@nixpkgs.nixlore.dev>
References: <518061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518061#issuecomment-4421825617
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> seems like `extraPrefs` is broken for me with this one. The non `-bin` librewolf package seems to work fine however.

I can't reproduce the issue. Using `extraPrefs` works on both `librewolf-bin-unwrapped` and `librewolf-unwrapped`. I used `defaultPref("browser.preferences.moreFromMozilla", true);` as an example for testing (it's disabled by the default Librewolf preferences). Putting it into `extraPrefs` does make it appear again for both versions.
