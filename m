From: "fxzzi" <fxzzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librewolf-bin-unwrapped: 150.0.1-1 -> 150.0.2-1
Date: Wed, 17 Jun 2026 14:36:57 +0000
Message-ID: <518061.c4731602696@nixpkgs.nixlore.dev>
In-Reply-To: <518061@nixpkgs.nixlore.dev>
References: <518061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518061#issuecomment-4731602696
X-GitHub-Login: fxzzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

now that `librewolf` is marked insecure and i can no longer use it (i am not going to build a browser from source), i'm trying to work out how I can set the sandbox back to false so that i can use `librewolf-bin`.

I've tried setting `pref("general.config.sandbox_enabled", false);` in the `librewolf.overrides.cfg` which doesn't seem to have done anything. I also tried overriding `librewolf-bin` with extraPrefs including the sandbox disabling one which also had no effect.

Does it need to be done specifically in this `local-settings.js` file? how can i modify that with nix? is symlinkJoin and then modify the file the best course of action here? Or could we add an override to librewolf-bin to set / unset the sandbox (keeping the default as the sandbox being enabled)

edit: couldn't find the `local-settings.js` within librewolf-bin to override, tried editing mozilla.cfg but got messy and gave up.
